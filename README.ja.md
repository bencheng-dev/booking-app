# 店舗予約アプリ（Shop Booking App）

[繁體中文](README.md) | **日本語**

[![Backend](https://github.com/bencheng-dev/booking-app/actions/workflows/backend.yml/badge.svg)](https://github.com/bencheng-dev/booking-app/actions/workflows/backend.yml)
[![Mobile](https://github.com/bencheng-dev/booking-app/actions/workflows/mobile.yml/badge.svg)](https://github.com/bencheng-dev/booking-app/actions/workflows/mobile.yml)

カフェ・美容室・整体院などの店舗の時間枠を予約できるモバイルアプリです。UI は**繁体字中国語と日本語**に対応しています。
お客様と店舗は同じアプリを使い、ログインしたアカウントの役割によって表示される画面が切り替わります。

> 本プロジェクトは個人のポートフォリオです。店舗名・住所・電話番号・アカウントはすべて架空のものです。

## このプロジェクトのポイント

**同じ時間枠が二重に予約されることは絶対にありません。**
20 人が同じ瞬間に同じ枠を予約しても、成功するのは 1 人だけです。アプリ側で「空いているか確認してから書き込む」のではなく、**データベースの一意制約**で保証し、**複数スレッドで同時に予約する統合テスト**で証明しています。詳しくは[二重予約の防止](#二重予約の防止)をご覧ください。

その他のポイント：

- **安全なログイン**：有効期限の短いアクセストークンと、使うたびに新しくなるリフレッシュトークン。古いリフレッシュトークンが再利用された場合は漏えいとみなし、そのユーザーのログインをすべて無効にします。
- **タイムゾーンに正しく対応**：時刻はすべて UTC で保存し、店舗ごとにタイムゾーンを持ちます。台北と東京の店舗は、それぞれ現地時間で表示されます。
- **エラーメッセージの多言語化**：バックエンドはエラーコードを返し、アプリが言語に合わせて中国語または日本語のメッセージを表示します。
- **自動テストと CI**：バックエンド 83 件（本物の PostgreSQL を使用）、アプリ 41 件のテストを、プッシュのたびに GitHub Actions で自動実行します。

## 機能

| お客様 | 店舗 |
|---|---|
| 会員登録・ログイン（役割は「お客様」） | 会員登録・ログイン（役割は「店舗」） |
| 店舗の検索・閲覧 | 店舗情報の作成・編集 |
| 日付と時間枠を選んで予約 | 曜日ごとの営業時間の設定 |
| 「今後の予約」と「履歴」の確認 | 定休日・臨時休業日の設定 |
| 予約の変更・キャンセル | 日付ごとの予約一覧、予約のキャンセル |
| 予約 1 時間前のリマインダー通知 | |
| 言語の切り替え（システム設定／繁體中文／日本語） | 言語の切り替え |

## 技術スタック

| 範囲 | 技術 |
|---|---|
| アプリ | Flutter 3.50、Dart 3.14、Riverpod 3（状態管理）、go_router 18（画面遷移）、Dio（HTTP 通信）、freezed（データモデル）、flutter_secure_storage（トークンの安全な保存）、flutter_local_notifications（リマインダー通知） |
| バックエンド | Java 21、Spring Boot 4.2、Spring Security + JWT、Spring Data JPA、Flyway（DB マイグレーション）、springdoc-openapi（API ドキュメント） |
| データベース | PostgreSQL 18 |
| テスト | JUnit 5、Testcontainers（バックエンド）／flutter_test、mocktail（アプリ） |
| インフラ | Docker、Docker Compose、GitHub Actions |

## システム構成

```mermaid
flowchart TB
    subgraph App["Flutter アプリ（iOS / Android）"]
        direction LR
        UI["画面<br/>presentation"] --> State["状態管理<br/>Riverpod"]
        State --> Repo["Repository<br/>data"]
        Repo --> Http["Dio + AuthInterceptor<br/>トークン自動更新"]
        Secure[("Secure Storage<br/>トークン")]
        Notify["ローカル通知"]
    end

    subgraph Docker["Docker Compose"]
        subgraph Backend["Spring Boot バックエンド"]
            direction LR
            Ctl["Controller<br/>REST API"] --> Svc["Service<br/>業務ロジック・トランザクション"]
            Svc --> Jpa["Repository<br/>JPA"]
            Sec["Spring Security<br/>JWT 認証"] --> Ctl
        end
        DB[("PostgreSQL<br/>一意制約で二重予約を防止")]
    end

    App -- "HTTPS / JSON" --> Backend
    Backend --> DB
    Repo -.-> Secure
    State -.-> Notify
```

### アプリのレイヤー構成

機能ごと（`auth`、`shops`、`bookings`、`owner`、`settings`）に 3 つのレイヤーに分けています。

```
features/bookings/
├── domain/        データモデル（Booking など）。フレームワークに依存しない
├── data/          Repository：API を呼び出し、JSON をモデルに変換
└── presentation/  画面と Riverpod の provider
```

- **レイヤーを分ける理由**：画面は API を直接呼ばず、必ず Repository を通します。テストでは Repository を偽物に差し替えるだけで、ネットワークやバックエンドなしで画面をテストできます。
- **共通機能**は `core/` にまとめています：通信、ログイン状態、ルーティング、多言語、時刻処理、通知。

### バックエンドのレイヤー構成

`Controller`（リクエストの受け取り・入力チェック）→ `Service`（業務ロジック・トランザクション）→ `Repository`（DB アクセス）。
パッケージは「controller／service」単位ではなく、機能単位（`auth`、`shop`、`booking`、`common`）で分けています。同じ機能のコードが一か所にまとまり、探しやすく変更しやすいためです。

## 主な設計判断

### 二重予約の防止

**よくあるが問題のある方法**：「この枠は空いているか」を先に確認し、空いていれば書き込む。
2 つのリクエストが同時に届くと、**両方が「空いている」と判断**し、両方とも書き込みに成功してしまう可能性があります（競合状態、レースコンディション）。バックエンドの台数が増えるほど起こりやすくなります。

**このプロジェクトの方法**：確認せずにそのまま書き込み、データベースに止めてもらう。

```sql
-- 同じ店舗・同じ開始時刻に「確定」の予約は 1 件だけ。
-- キャンセル済みの予約は対象外なので、キャンセルされた枠は再び予約できる。
CREATE UNIQUE INDEX uq_bookings_active_slot
    ON bookings (shop_id, start_at)
    WHERE status = 'CONFIRMED';
```

1. まずリクエストの妥当性を確認：実在する枠か、未来の時刻か、営業日か、60 日先までに収まっているか。
2. そのまま書き込む（**空きの事前確認はしない**）。
3. 2 番目のリクエストは一意制約に違反して失敗し、バックエンドが `409 SLOT_ALREADY_BOOKED` に変換します。
4. アプリは「この枠は先ほど予約されました」と表示し、空き枠を再読み込みします。

**この方法が良い理由**：同時書き込みの安全な処理は、データベースが本来得意とするところです。バックエンドが何台あっても、最終的には同じデータベースが判定します。

**もう一つの競合**：同じ予約に対して「キャンセル」と「予約変更」が同時に行われるケース。これは**楽観的ロック**（`@Version` カラム）で対応しています。後から書き込んだ側はデータが変更済みであることに気づき、`409 CONCURRENT_MODIFICATION` を受け取ります。相手の変更を黙って上書きすることはありません。

**テストによる証明**（`BookingConcurrencyIntegrationTest`）：

- 20 人のお客様が同時に同じ枠を予約 → ちょうど 1 人だけ成功し、19 人は `SLOT_ALREADY_BOOKED`
- 10 人のお客様が同時に同じ空き枠へ予約を変更 → ちょうど 1 人だけ成功
- 同じ予約へのキャンセルと予約変更が同時に発生 → どちらの更新も失われない

### ログインとトークン

- **アクセストークン**（JWT、有効期限 15 分）：API を呼ぶたびに付けて送ります。サーバーがログイン状態を保持しないため、バックエンドをそのまま複数台に増やせます。
- **リフレッシュトークン**（有効期限 14 日）：アクセストークンが切れたら、これで新しいトークンを発行します。
  - データベースには**ハッシュ値だけ**を保存。データベースが漏えいしても、使えるトークンは取り出せません。
  - **使うたびに新しいものに交換**（ローテーション）。古いトークンが再び使われた場合は盗難の可能性があるとみなし、そのユーザーのリフレッシュトークンをすべて無効にします。
  - 同じリフレッシュトークンを同時に 5 回送っても、成功するのは 1 回だけです（`RefreshTokenConcurrencyIntegrationTest`）。
- **アプリ側**：
  - トークンは通常の設定ファイルではなく、Keychain（iOS）／Keystore（Android）で暗号化された領域に保存します。
  - 複数のリクエストが同時にトークン切れになっても、**更新は 1 回だけ**行い、他のリクエストは更新後に再送します（`auth_interceptor_test`）。
  - 通信エラーで更新に失敗した場合は、ログアウトさせません。

### 時刻とタイムゾーン

- データベースの時刻はすべて `timestamptz`（UTC）で保存し、店舗ごとに IANA タイムゾーン（`Asia/Taipei`、`Asia/Tokyo` など）を持ちます。
- 営業時間・予約可能な枠・画面表示は、すべて**店舗のタイムゾーン**で計算します。例えば東京の店舗が朝 10:00 に開店する場合、データベースには UTC 01:00 として保存されますが、お客様の端末がどのタイムゾーンでも「10:00（東京時間）」と表示されます。
- 今後の予約がある間は、枠の長さとタイムゾーンを変更できません（`SCHEDULE_SETTINGS_LOCKED`）。既存の予約が新しい枠とずれるのを防ぐためです。

### エラー処理と多言語対応

- バックエンドのエラーは [Problem Details（RFC 9457）](https://www.rfc-editor.org/rfc/rfc9457) 形式に統一し、`code` フィールド（例：`SLOT_ALREADY_BOOKED`）を付けています。
- アプリは `code` に応じて翻訳済みのメッセージを表示し、**バックエンドの英語の説明文をそのまま表示しません**。バックエンドの文言を変えてもアプリに影響せず、翻訳もアプリ側（`lib/l10n/app_zh.arb`、`app_ja.arb`）に集約できます。
- 繁体字中国語には `zh-Hant-TW` ロケールを使っています。`zh` だけだと、Flutter 標準の日付ピッカーなどが簡体字で表示されてしまうためです。

### データベースのバージョン管理

テーブル構造は Flyway で管理しており（`backend/src/main/resources/db/migration`）、バックエンド起動時に自動で順番に適用されます。手動で SQL を実行する必要はありません。
デモデータは別フォルダ（`db/seed`）に置き、`demo` プロファイルを有効にしたときだけ読み込みます。本番環境にデモデータが混ざることはありません。

## はじめかた

### 必要なツール

| ツール | 用途 |
|---|---|
| [Docker Desktop](https://www.docker.com/products/docker-desktop/) | バックエンドとデータベースの実行（必須） |
| Flutter 3.50 | アプリの実行 |
| Xcode（iOS シミュレーター）または Android Studio（Android エミュレーター） | アプリの実行 |
| Java 21 | バックエンドのテストをローカルで実行する場合のみ |

### 1. バックエンドとデータベースを起動

```bash
docker compose up -d --build --wait
```

- 初回はイメージのダウンロードとビルドで数分かかります。
- 起動後、http://localhost:8080/swagger-ui.html で全 API を確認できます。
- デフォルトで架空のデモ店舗とアカウントが読み込まれます。設定にはすべて開発用のデフォルト値があり、変更する場合は `.env.example` を `.env` にコピーして編集します。

停止（データは残ります）：

```bash
docker compose down
```

### 2. アプリを実行

```bash
cd mobile
flutter pub get
flutter run
```

- **iOS シミュレーター**は `http://localhost:8080`、**Android エミュレーター**は `http://10.0.2.2:8080`（エミュレーターからホスト PC に接続するための特別なアドレス）に自動で接続します。追加の設定は不要です。
- 別のサーバーに接続する場合は、ビルド時に指定します：`flutter run --dart-define=API_BASE_URL=https://api.example.com`

### デモアカウント

パスワードはすべて `password123` です。

| アカウント | 役割 | 名前 | 店舗 |
|---|---|---|---|
| `customer@example.com` | お客様 | 王小明 | — |
| `customer.jp@example.com` | お客様 | 山田花子 | — |
| `owner1@example.com` | 店舗 | 林店長 | 森日咖啡（台北、1 枠 60 分） |
| `owner2@example.com` | 店舗 | 陳店長 | 青石髮藝（台北、60 分） |
| `owner3@example.com` | 店舗 | 佐藤店長 | ひだまり整体院（東京、30 分） |
| `owner4@example.com` | 店舗 | 鈴木店長 | そば処 すずね（東京、90 分） |

## テスト

### バックエンド（83 件）

```bash
cd backend
./gradlew test
```

- **Testcontainers** で本物の PostgreSQL を自動起動します（Docker の起動が必要）。
- **H2 などのインメモリ DB を使わない理由**：二重予約の防止は PostgreSQL の部分一意インデックス（`WHERE status = 'CONFIRMED'`）に依存しています。別のデータベースでテストしても、本番で正しく動くことの証明にはなりません。
- 内容：API の統合テスト、時間枠の計算、権限チェック（お客様は店舗用 API を呼べない）、同時予約のテスト。

### アプリ（41 件）

```bash
cd mobile
flutter test
```

- **ユニットテスト**：ログイン状態による画面遷移、トークン更新が 1 回だけ行われること、タイムゾーン変換、リマインダーの予約、エラーメッセージの対応付け。
- **Widget テスト**：ログイン、枠の選択、予約、キャンセル、休業日の設定、ロケール。本物の API の代わりに偽の Repository を使うので、バックエンドは不要です。
- シミュレーターで実際に操作して見つけたバグには**回帰テスト**を追加し、修正前のコードではそのテストが失敗することを確認しています。例：予約をキャンセルしても、店舗画面の枠が予約可能に戻らない不具合。

## CI（GitHub Actions）

| Workflow | 実行タイミング | 内容 |
|---|---|---|
| [Backend](.github/workflows/backend.yml) | `backend/` に変更があったとき | 全テスト（本物の PostgreSQL）、Docker イメージのビルド |
| [Mobile](.github/workflows/mobile.yml) | `mobile/` に変更があったとき | フォーマット確認 → 自動生成コードが最新か確認 → 静的解析 → テスト → Android ビルド |

設計上の考慮点：

- **変更があった部分だけ実行**：アプリだけを変更したときはバックエンドのテストを実行せず、時間を節約します。
- **軽いチェックから先に実行**：フォーマット・解析・テストは約 1 分。失敗した場合は約 5 分かかる Android ビルドを実行しません。
- **最小権限**：CI にはコードの読み取り権限だけを与えています。
- **CI では iOS をビルドしない**：GitHub の macOS ランナーはコストが高いためです。iOS はローカルのシミュレーターで実際に動作確認済みです。

## ディレクトリ構成

```
booking-app/
├── backend/                 Spring Boot バックエンド
│   ├── src/main/java/…/     auth、shop、booking、common
│   ├── src/main/resources/
│   │   ├── db/migration/    テーブル構造（Flyway）
│   │   └── db/seed/         デモデータ（demo プロファイルのみ）
│   ├── src/test/            統合テスト（Testcontainers）
│   └── Dockerfile
├── mobile/                  Flutter アプリ
│   ├── lib/core/            通信、ログイン状態、ルーティング、多言語、時刻、通知
│   ├── lib/features/        auth、shops、bookings、owner、settings
│   ├── lib/l10n/            翻訳ファイル（繁体字中国語・日本語）
│   └── test/
├── docs/                    本番リリース前のチェックリスト
├── docker-compose.yml
└── .github/workflows/       CI
```

## API 一覧

詳細な仕様は、バックエンド起動後に Swagger UI（http://localhost:8080/swagger-ui.html）でご確認ください。

| メソッド | パス | 内容 | 権限 |
|---|---|---|---|
| POST | `/api/v1/auth/register` | 会員登録 | 公開 |
| POST | `/api/v1/auth/login` | ログイン | 公開 |
| POST | `/api/v1/auth/refresh` | トークン更新 | 公開 |
| POST | `/api/v1/auth/logout` | ログアウト | 公開 |
| GET | `/api/v1/me` | 自分のアカウント情報 | ログイン済み |
| GET | `/api/v1/shops` | 店舗検索 | 公開 |
| GET | `/api/v1/shops/{shopId}` | 店舗詳細 | 公開 |
| GET | `/api/v1/shops/{shopId}/availability` | 指定日の枠と空き状況 | 公開 |
| POST | `/api/v1/bookings` | 予約 | お客様 |
| GET | `/api/v1/bookings/me` | 自分の予約一覧 | お客様 |
| GET | `/api/v1/bookings/{bookingId}` | 予約詳細 | お客様 |
| POST | `/api/v1/bookings/{bookingId}/reschedule` | 予約変更 | お客様 |
| POST | `/api/v1/bookings/{bookingId}/cancel` | キャンセル | お客様 |
| POST / GET / PUT | `/api/v1/owner/shop` | 自分の店舗の作成・取得・更新 | 店舗 |
| GET / PUT | `/api/v1/owner/shop/business-hours` | 営業時間 | 店舗 |
| GET / POST | `/api/v1/owner/shop/closed-dates` | 休業日 | 店舗 |
| DELETE | `/api/v1/owner/shop/closed-dates/{date}` | 休業日の削除 | 店舗 |
| GET | `/api/v1/owner/shop/bookings` | 店舗の予約一覧 | 店舗 |
| POST | `/api/v1/owner/bookings/{bookingId}/cancel` | 店舗側からのキャンセル | 店舗 |

## 現時点での制限

コア機能に集中するため、以下は意図的に簡略化しているか、未実装の部分です。

- **リマインダー通知は端末内でスケジュール**しています。店舗が予約をキャンセルした場合、お客様がアプリを開くまでリマインダーは取り消されません。本番サービスではサーバーからのプッシュ通知（FCM / APNs）に置き換えるべきです。
- **1 つの店舗アカウントにつき店舗は 1 つ**だけです。複数スタッフでの共有機能もありません。
- **決済、レビュー、キャンセル待ち**はありません。
- **Android はエミュレーターでの手動テストが未実施**です。CI で Android のビルドと自動テストは確認していますが、手動での動作確認は iOS シミュレーターのみです。
- **CI では iOS をビルドしていません**（理由は上記 CI の章を参照）。

## 本番リリース前に必要な対応

現在の設定はローカル開発とデモ用です。例えばデータベースのパスワードや JWT の署名鍵には開発用のデフォルト値があり、デモアカウントも読み込まれます。
本番リリース前に必ず変更すべき項目（秘密情報の管理、デモデータの無効化、HTTPS、マネージド DB、ストア公開の準備）と、すでに本番を見据えて用意している設計は、以下にまとめています。

👉 **[docs/production-checklist.ja.md](docs/production-checklist.ja.md)**
