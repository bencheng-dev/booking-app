# 店家預約 App（Shop Booking App）

**繁體中文** | [日本語](README.ja.md)

[![Backend](https://github.com/bencheng-dev/booking-app/actions/workflows/backend.yml/badge.svg)](https://github.com/bencheng-dev/booking-app/actions/workflows/backend.yml)
[![Mobile](https://github.com/bencheng-dev/booking-app/actions/workflows/mobile.yml/badge.svg)](https://github.com/bencheng-dev/booking-app/actions/workflows/mobile.yml)

讓顧客預約咖啡廳、美髮、整骨院等店家時段的手機 App，介面支援**繁體中文與日文**。
顧客和店家使用同一個 App，登入後依身分顯示不同的畫面。

> 本專案為個人作品集。所有店家、地址、電話與帳號皆為虛構資料。

## 這個專案的重點

**同一個時段絕對不會被重複預約。**
就算 20 個人在同一瞬間搶同一個時段，也只有 1 個人會成功。這不是靠程式裡「先查有沒有人訂、再寫入」，而是交給**資料庫的唯一約束**保證，並用**多執行緒同時搶訂的整合測試**證明。詳見[防止重複預約](#防止重複預約)。

其他重點：

- **登入安全**：短效期的 access token，加上每次使用就更換的 refresh token；舊的 refresh token 被重複使用時，判定為外洩，該使用者的所有登入一律失效。
- **跨時區正確**：時間一律以 UTC 儲存，每間店有自己的時區。台北和東京的店家都顯示當地時間。
- **錯誤訊息多語化**：後端回傳錯誤代碼，App 依語言顯示對應的中文或日文訊息。
- **自動化測試與 CI**：後端 83 個測試（使用真的 PostgreSQL）、App 41 個測試，每次推送都由 GitHub Actions 自動執行。

## 功能

| 顧客 | 店家 |
|---|---|
| 註冊、登入（身分選「顧客」） | 註冊、登入（身分選「店家」） |
| 搜尋與瀏覽店家 | 建立與編輯店家資料 |
| 選擇日期與時段預約 | 設定每週營業時間 |
| 查看「即將到來」與「歷史紀錄」 | 設定公休日 |
| 改期、取消預約 | 依日期查看預約，並可取消 |
| 預約前 1 小時的提醒通知 | |
| 切換語言（跟隨系統／繁體中文／日本語） | 切換語言 |

## 技術

| 範圍 | 使用技術 |
|---|---|
| App | Flutter 3.50、Dart 3.14、Riverpod 3（狀態管理）、go_router 18（頁面路由）、Dio（網路連線）、freezed（資料模型）、flutter_secure_storage（安全儲存登入憑證）、flutter_local_notifications（提醒通知） |
| 後端 | Java 21、Spring Boot 4.2、Spring Security + JWT、Spring Data JPA、Flyway（資料庫版本管理）、springdoc-openapi（API 文件） |
| 資料庫 | PostgreSQL 18 |
| 測試 | JUnit 5、Testcontainers（後端）；flutter_test、mocktail（App） |
| 基礎設施 | Docker、Docker Compose、GitHub Actions |

## 系統架構

```mermaid
flowchart TB
    subgraph App["Flutter App（iOS / Android）"]
        direction LR
        UI["畫面<br/>presentation"] --> State["狀態管理<br/>Riverpod"]
        State --> Repo["Repository<br/>data"]
        Repo --> Http["Dio + AuthInterceptor<br/>自動換發 token"]
        Secure[("Secure Storage<br/>登入憑證")]
        Notify["本機提醒通知"]
    end

    subgraph Docker["Docker Compose"]
        subgraph Backend["Spring Boot 後端"]
            direction LR
            Ctl["Controller<br/>REST API"] --> Svc["Service<br/>商業邏輯・交易"]
            Svc --> Jpa["Repository<br/>JPA"]
            Sec["Spring Security<br/>JWT 驗證"] --> Ctl
        end
        DB[("PostgreSQL<br/>唯一約束防重複預約")]
    end

    App -- "HTTPS / JSON" --> Backend
    Backend --> DB
    Repo -.-> Secure
    State -.-> Notify
```

### App 的分層

每個功能（`auth`、`shops`、`bookings`、`owner`、`settings`）都分成三層：

```
features/bookings/
├── domain/        資料模型（Booking 等），不依賴任何框架
├── data/          Repository：呼叫 API、把 JSON 轉成模型
└── presentation/  畫面與 Riverpod provider
```

- **為什麼分層**：畫面不直接呼叫 API，只透過 Repository。測試時把 Repository 換成假的，就能在沒有網路、沒有後端的情況下測試畫面。
- **共用功能**放在 `core/`：網路連線、登入狀態、路由、多語系、時間處理、通知。

### 後端的分層

`Controller`（接收請求、驗證參數）→ `Service`（商業邏輯、交易）→ `Repository`（存取資料庫）。
依功能分成 `auth`、`shop`、`booking`、`common` 四個套件，而不是依「controller／service」分，因為同一個功能的程式放在一起比較好找、好改。

## 主要設計決定

### 防止重複預約

**常見但有問題的做法**：先查「這個時段有沒有人訂」，沒有才寫入。
兩個請求如果同時進來，可能**都查到「沒人訂」**，然後都寫入成功，造成重複預約。這叫競爭條件（race condition）。後端開越多台，越容易發生。

**這個專案的做法**：直接寫入，讓資料庫擋。

```sql
-- 同一間店、同一個開始時間，只能有一筆「已確認」的預約。
-- 已取消的預約不算，所以取消後的時段可以再被預約。
CREATE UNIQUE INDEX uq_bookings_active_slot
    ON bookings (shop_id, start_at)
    WHERE status = 'CONFIRMED';
```

1. 先檢查請求合不合理：時段存在、在未來、店家有營業、沒有超過 60 天後。
2. 直接寫入，**不先查有沒有人訂**。
3. 第二個寫入的請求會違反唯一約束而失敗，後端轉成 `409 SLOT_ALREADY_BOOKED`。
4. App 收到後顯示「這個時段剛被預約走了」，並重新載入可預約的時段。

**為什麼這樣比較好**：資料庫本來就能安全處理同時寫入。不論後端有幾台，最後都是由同一個資料庫把關。

**另外一種衝突**：同一筆預約同時被「取消」和「改期」。這用**樂觀鎖**（`@Version` 欄位）處理：後寫入的那一方發現資料已經被改過，會收到 `409 CONCURRENT_MODIFICATION`，不會默默蓋掉對方的修改。

**測試證明**（`BookingConcurrencyIntegrationTest`）：

- 20 個顧客同時預約同一個時段 → 剛好 1 個成功，19 個收到 `SLOT_ALREADY_BOOKED`
- 10 個顧客同時把預約改到同一個空時段 → 剛好 1 個成功
- 同一筆預約同時取消和改期 → 不會有任何一方的修改遺失

### 登入與 token

- **Access token**（JWT，15 分鐘有效）：每次呼叫 API 時附上。後端不需要記住誰登入了，所以可以直接多開幾台。
- **Refresh token**（14 天有效）：access token 過期時，用它換一組新的。
  - 資料庫只存它的**雜湊值**，就算資料庫外洩，也拿不到能用的 token。
  - **每用一次就換新的**（rotation）。如果有人拿舊的再來換，代表 token 可能被偷了，該使用者的所有 refresh token 立刻失效。
  - 同一個 refresh token 同時送 5 次，只有 1 次會成功（`RefreshTokenConcurrencyIntegrationTest`）。
- **App 端**：
  - token 存在 Keychain（iOS）或 Keystore（Android）加密的儲存空間，不是一般的設定檔。
  - 同時有好幾個請求都遇到 token 過期時，**只會換發一次**，其他請求等它換完再重送（`auth_interceptor_test`）。
  - 網路斷線導致換發失敗時，不會把使用者登出。

### 時間與時區

- 資料庫一律用 `timestamptz`（UTC）儲存時間，每間店另外存自己的 IANA 時區，例如 `Asia/Taipei`、`Asia/Tokyo`。
- 營業時間、可預約時段、畫面顯示都依**店家的時區**計算。例如東京的店早上 10:00 開門，資料庫存的是 UTC 01:00；不論顧客的手機設在哪個時區，看到的都是「10:00（東京時間）」。
- 有未來預約時，店家不能修改時段長度與時區（`SCHEDULE_SETTINGS_LOCKED`），避免已存在的預約對不上新的時段。

### 錯誤處理與多語系

- 後端錯誤統一使用 [Problem Details（RFC 9457）](https://www.rfc-editor.org/rfc/rfc9457) 格式，並帶一個 `code` 欄位，例如 `SLOT_ALREADY_BOOKED`。
- App 依 `code` 顯示翻譯好的訊息，**不直接顯示後端的英文說明**。後端改文字不會影響 App，翻譯也全部集中在 App 端（`lib/l10n/app_zh.arb`、`app_ja.arb`）。
- 繁體中文使用 `zh-Hant-TW` 語系。只寫 `zh` 的話，Flutter 內建的日期選擇器等元件會顯示成簡體中文。

### 資料庫版本管理

資料表結構用 Flyway 管理（`backend/src/main/resources/db/migration`），後端啟動時會自動依序套用，不需要手動執行 SQL。
示範資料放在另一個資料夾（`db/seed`），只有啟用 `demo` 設定時才會載入，所以正式環境不會混進假資料。

## 快速開始

### 需要的工具

| 工具 | 用途 |
|---|---|
| [Docker Desktop](https://www.docker.com/products/docker-desktop/) | 執行後端與資料庫（必要） |
| Flutter 3.50 | 執行 App |
| Xcode（iOS 模擬器）或 Android Studio（Android 模擬器） | 執行 App |
| Java 21 | 只有在本機跑後端測試時才需要 |

### 1. 啟動後端與資料庫

```bash
docker compose up -d --build --wait
```

- 第一次會下載映像檔並編譯，需要幾分鐘。
- 完成後打開 http://localhost:8080/swagger-ui.html 可以看到所有 API。
- 預設會載入虛構的示範店家與帳號。設定都有開發用的預設值；要修改的話，複製 `.env.example` 成 `.env` 再改。

停止（資料會保留）：

```bash
docker compose down
```

### 2. 執行 App

```bash
cd mobile
flutter pub get
flutter run
```

- **iOS 模擬器**會連到 `http://localhost:8080`，**Android 模擬器**會連到 `http://10.0.2.2:8080`（Android 模擬器用這個位址連到電腦本身），不需要另外設定。
- 要連到其他伺服器時，在編譯時指定：`flutter run --dart-define=API_BASE_URL=https://api.example.com`

### 示範帳號

所有帳號的密碼都是 `password123`。

| 帳號 | 身分 | 名稱 | 店家 |
|---|---|---|---|
| `customer@example.com` | 顧客 | 王小明 | — |
| `customer.jp@example.com` | 顧客 | 山田花子 | — |
| `owner1@example.com` | 店家 | 林店長 | 森日咖啡（台北，60 分鐘一個時段） |
| `owner2@example.com` | 店家 | 陳店長 | 青石髮藝（台北，60 分鐘） |
| `owner3@example.com` | 店家 | 佐藤店長 | ひだまり整体院（東京，30 分鐘） |
| `owner4@example.com` | 店家 | 鈴木店長 | そば処 すずね（東京，90 分鐘） |

## 測試

### 後端（83 個）

```bash
cd backend
./gradlew test
```

- 使用 **Testcontainers** 自動啟動真的 PostgreSQL，需要 Docker 在執行中。
- **為什麼不用 H2 之類的記憶體資料庫**：防重複預約靠的是 PostgreSQL 的部分唯一索引（`WHERE status = 'CONFIRMED'`），用其他資料庫測試，就無法證明正式環境會不會出錯。
- 包含：API 整合測試、時段計算、權限檢查（顧客不能呼叫店家的 API）、同時搶訂測試。

### App（41 個）

```bash
cd mobile
flutter test
```

- **單元測試**：登入路由判斷、token 換發只會發生一次、時區換算、提醒通知排程、錯誤訊息對應。
- **Widget 測試**：登入、選時段、預約、取消、公休日設定、語系。用假的 Repository 取代真的 API，不需要後端。
- 實際在模擬器上操作時發現的 bug，都補上了**回歸測試**，並確認這些測試在修正前的程式上會失敗。例如：取消預約後，店家頁面的時段沒有恢復成可預約。

## CI（GitHub Actions）

| Workflow | 什麼時候執行 | 內容 |
|---|---|---|
| [Backend](.github/workflows/backend.yml) | `backend/` 有變動時 | 全部測試（真的 PostgreSQL）、編譯 Docker 映像檔 |
| [Mobile](.github/workflows/mobile.yml) | `mobile/` 有變動時 | 格式檢查 → 確認自動產生的程式碼是最新的 → 靜態分析 → 測試 → 編譯 Android |

設計上的考量：

- **只跑有變動的部分**：只改 App 時不跑後端測試，節省時間。
- **便宜的檢查先跑**：格式、分析、測試約 1 分鐘，失敗就不會再花約 5 分鐘編譯 Android。
- **最小權限**：CI 只有讀取程式碼的權限。
- **CI 不編譯 iOS**：GitHub 的 macOS 機器成本較高；iOS 已在本機的模擬器上實際測試過。

## 專案結構

```
booking-app/
├── backend/                 Spring Boot 後端
│   ├── src/main/java/…/     auth、shop、booking、common
│   ├── src/main/resources/
│   │   ├── db/migration/    資料表結構（Flyway）
│   │   └── db/seed/         示範資料（只在 demo 設定時載入）
│   ├── src/test/            整合測試（Testcontainers）
│   └── Dockerfile
├── mobile/                  Flutter App
│   ├── lib/core/            網路、登入狀態、路由、多語系、時間、通知
│   ├── lib/features/        auth、shops、bookings、owner、settings
│   ├── lib/l10n/            翻譯檔（繁體中文、日文）
│   └── test/
├── docs/                    上線前調整清單
├── docker-compose.yml
└── .github/workflows/       CI
```

## API 一覽

完整規格請啟動後端後查看 Swagger UI（http://localhost:8080/swagger-ui.html）。

| 方法 | 路徑 | 說明 | 權限 |
|---|---|---|---|
| POST | `/api/v1/auth/register` | 註冊 | 公開 |
| POST | `/api/v1/auth/login` | 登入 | 公開 |
| POST | `/api/v1/auth/refresh` | 換發 token | 公開 |
| POST | `/api/v1/auth/logout` | 登出 | 公開 |
| GET | `/api/v1/me` | 自己的帳號資料 | 已登入 |
| GET | `/api/v1/shops` | 搜尋店家 | 公開 |
| GET | `/api/v1/shops/{shopId}` | 店家詳細資料 | 公開 |
| GET | `/api/v1/shops/{shopId}/availability` | 某一天的時段與是否可預約 | 公開 |
| POST | `/api/v1/bookings` | 預約 | 顧客 |
| GET | `/api/v1/bookings/me` | 自己的預約 | 顧客 |
| GET | `/api/v1/bookings/{bookingId}` | 預約詳細資料 | 顧客 |
| POST | `/api/v1/bookings/{bookingId}/reschedule` | 改期 | 顧客 |
| POST | `/api/v1/bookings/{bookingId}/cancel` | 取消 | 顧客 |
| POST / GET / PUT | `/api/v1/owner/shop` | 建立／查看／修改自己的店 | 店家 |
| GET / PUT | `/api/v1/owner/shop/business-hours` | 營業時間 | 店家 |
| GET / POST | `/api/v1/owner/shop/closed-dates` | 公休日 | 店家 |
| DELETE | `/api/v1/owner/shop/closed-dates/{date}` | 刪除公休日 | 店家 |
| GET | `/api/v1/owner/shop/bookings` | 店家的預約 | 店家 |
| POST | `/api/v1/owner/bookings/{bookingId}/cancel` | 店家取消預約 | 店家 |

## 目前的限制

為了專注在核心功能，以下是刻意簡化或尚未完成的部分：

- **提醒通知在手機本機排程**：店家取消預約時，顧客要打開 App 才會同步取消提醒。正式服務應改用伺服器推播（FCM / APNs）。
- **一個店家帳號只能有一間店**，也沒有多位員工共用帳號的功能。
- **沒有付款、評價、等候名單**。
- **Android 尚未在模擬器上實際操作測試**：CI 會確認 Android 能編譯，自動化測試也都有跑，但手動操作測試只在 iOS 模擬器上做過。
- **CI 沒有編譯 iOS**（原因見上方 CI 章節）。

## 上線前要調整的項目

目前的設定是為了本機開發與展示，例如資料庫密碼與 JWT 金鑰都有開發用的預設值，也會載入示範帳號。
正式上線前必須修改的項目（金鑰管理、關閉示範資料、HTTPS、代管資料庫、App 上架準備），以及已經為上線準備好的設計，整理在：

👉 **[docs/production-checklist.md](docs/production-checklist.md)**
