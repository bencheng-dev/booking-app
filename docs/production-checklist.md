# 上線前調整清單

**繁體中文** | [日本語](production-checklist.ja.md)

這個專案目前的設定是為了**本機開發與展示**。正式上線前要調整的項目整理如下，分成「一定要改」與「建議加上」，最後列出已經為上線準備好的設計。

---

## 一、一定要改（不改會有安全或資料風險）

### 1. 密碼與金鑰改由外部提供，並拿掉預設值

目前有開發用的預設值：

| 設定 | 目前位置 | 預設值 |
|---|---|---|
| `JWT_SECRET`（簽發登入憑證的金鑰） | `docker-compose.yml`、`backend/src/main/resources/application.yml` | `dev-only-secret-...` |
| `DB_PASSWORD`（資料庫密碼） | 同上 | `booking` |

- [ ] 改由雲端密碼管理服務提供（例如 AWS Secrets Manager、GCP Secret Manager、Azure Key Vault）。
- [ ] 刪除 `application.yml` 與 `docker-compose.yml` 中的預設值，讓「忘了設定」時程式直接啟動失敗，而不是默默使用不安全的值。
  - 目前金鑰長度不足 32 字元時，程式已會拒絕啟動，這是同樣的「及早失敗」原則。
- [ ] `JWT_SECRET` 使用隨機產生的長字串，例如 `openssl rand -base64 48`。

### 2. 關閉示範資料

- [ ] 正式環境**不可**啟用 `demo` 設定檔（`SPRING_PROFILES_ACTIVE`，目前 `docker-compose.yml` 預設為 `demo`）。
- 原因：`demo` 會自動建立 `customer@example.com / password123` 等公開密碼的帳號。

### 3. 全程使用 HTTPS

- [ ] 在後端前面放負責 HTTPS 的服務：反向代理（Nginx、Caddy）或雲端負載平衡器。
- [ ] App 的 API 網址在編譯時指定，不需要改程式碼：
  ```bash
  flutter build ipa       --dart-define=API_BASE_URL=https://api.example.com
  flutter build appbundle --dart-define=API_BASE_URL=https://api.example.com
  ```
- 已處理：Android 正式版預設禁止 http，只有開發版（`android/app/src/debug/AndroidManifest.xml`）允許。
- [ ] iOS 的 `Info.plist` 有 `NSAllowsLocalNetworking`（允許連本機網路），正式版可以移除。

### 4. 資料庫改用雲端代管服務

- [ ] 改用代管的 PostgreSQL，例如 AWS RDS、Google Cloud SQL、Azure Database for PostgreSQL，不要和後端一起跑在 Docker Compose 裡。
- [ ] 開啟自動備份，並**實際演練一次從備份還原**。
- [ ] 資料庫不對外公開，只允許後端所在的網路連線。

### 5. App 上架準備

- [ ] App 識別碼：目前 iOS 是 `com.portfolio.bookingApp`、Android 是 `com.portfolio.booking_app`，改成自己的網域格式。
- [ ] 開發者帳號：Apple Developer Program（年費）、Google Play Console（一次性費用）。
- [ ] 正式版簽章：iOS 憑證與描述檔、Android 上傳金鑰。金鑰不可放進 git。
- [ ] App 圖示與啟動畫面。
- [ ] 隱私權政策網址（兩個商店都要求），說明收集哪些資料、存在哪裡。
- [ ] 符合當地個資法規：台灣《個人資料保護法》、日本《個人情報保護法》。

---

## 二、建議加上（更穩定、更安全）

| 項目 | 原因 |
|---|---|
| 登入次數限制 | 防止暴力破解密碼（短時間大量猜測） |
| 定期清理過期的 refresh token | 每次登入都會新增一筆，資料表會持續變大 |
| 關閉或保護 Swagger API 文件（`/swagger-ui.html`） | 開發時方便，但正式環境不應對外公開所有 API |
| 伺服器推播通知（FCM / APNs） | 目前提醒是手機本機排程，店家取消預約時，要等顧客打開 App 才會同步；推播可以即時通知 |
| 錯誤追蹤與監控 | 例如 Sentry、Firebase Crashlytics，以及伺服器的日誌與警報，問題發生時能主動得知 |
| 自動部署 | 在 CI 測試通過後自動部署，減少手動操作出錯 |

---

## 三、已經為上線準備好的設計

1. **Docker 映像檔符合正式環境規格**
   - 分層建置：程式碼更新時只需重新傳送變動的部分。
   - 以非管理員身分執行，降低被入侵時的影響範圍。
   - 記憶體上限依容器大小自動調整。
   - 可直接部署到 AWS ECS、Google Cloud Run、Azure Container Apps 等服務。
2. **後端可以水平擴充（直接多開幾台）**
   - 登入使用 JWT，伺服器不需要保存登入狀態，任何一台都能處理任何請求。
3. **開多台後端，防重複預約依然有效**
   - 防重複預約交給資料庫的唯一約束（partial unique index），不是在程式裡「先查再寫」。
   - 不論有幾台後端同時寫入，都由同一個資料庫把關，同一時段只會有一筆成功。
   - 這一點有多執行緒同時搶訂的整合測試證明。
4. **資料庫結構有版本管理**
   - 使用 Flyway，部署時自動依序套用資料表變更，不需要手動執行 SQL。
5. **時間統一以 UTC 儲存**
   - 伺服器部署在哪個時區都不影響預約時間。
   - 每間店另存自己的時區，畫面顯示店家當地時間。
6. **設定與程式分離**
   - 資料庫連線、金鑰、API 網址都由環境變數或編譯參數提供，換環境不需要改程式碼。
