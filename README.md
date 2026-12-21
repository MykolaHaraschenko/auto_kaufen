# AutoFinder

Used-car search for Germany (cars up to 30.000 €): search with filters, car details with a price history,
side-by-side comparison of up to 4 cars, price alerts («Merkliste»), promotions as full-screen stories, and settings.

```
auto_seller/
├── app/                 Flutter app (Android, iOS, web)
├── backend/             Go REST API
├── Docs/design/         Design system + screen mockups
├── docker-compose.yml   PostgreSQL 17 + API
└── .env.example         Settings for docker compose
```

## Architecture

### App (`app/`)

Layered, feature-first. Dependencies point inwards: UI → domain ← data.

| Folder | Contents |
| --- | --- |
| `lib/domain/` | Plain models (freezed: `Car`, `PricePoint`, `SearchFilter`, `WatchlistEntry`, `Equipment`, `Promotion`, `AppSettings`, …) and interfaces: `CarRepository`, `PromotionRepository`, `CompareStore`, `WatchlistStore`, `SettingsStore`, `NotificationPermissionService`, `ConnectivityService`, `CallService` |
| `lib/data/` | Implementations: `CarRepositoryApi`, `PromotionRepositoryApi` (Dio, DTOs + mappers), shared_preferences stores, url_launcher (calls), connectivity_plus, stub notification permission |
| `lib/ui/<feature>/{bloc,view,widgets}` | `search`, `car_details`, `compare`, `watchlist`, `promotions`, `settings`, `welcome`; `ui/core` holds theme (`PriceColors` extension), shared widgets, enum labels |
| `lib/config/di.dart` | get_it registrations |
| `lib/routing/` | go_router: 4 tabs (StatefulShellRoute) + `/car/:id`, `/promotion/:id`, `/welcome` |
| `lib/l10n/` | `app_de.arb` (template) + `app_en.arb`, used via `context.l10n` |

State: flutter_bloc. Screen state lives in screen-scoped blocs (`SearchBloc`, `FilterCubit`, `CarDetailsCubit`).
App-wide state is provided above the router in `app.dart`:

- `CompareCubit` stores up to 4 car snapshots locally, so comparison also works offline.
- `WatchlistCubit` keeps price alerts locally and drives the unread dot on the tab.
- `SettingsCubit` stores the settings (push, minimum saving, language, start screen seen) and is read before `runApp`.
- `PromotionsCubit` loads the promotions for the circles on the search screen and the stories.
- `ConnectivityCubit` shows the «Keine Internetverbindung» banner.

The app has one fixed colour palette (`AppTheme.theme`); the system's dark mode is ignored on purpose. The start
screen opens on the first launch only and can be opened again from the settings.

Push notifications (FCM) are not built yet. `NotificationPermissionService` has a stub implementation. Replace it
in `di.dart` with a real one; the UI does not change.

### Backend (`backend/`)

Go 1.25+, `net/http` ServeMux (Go 1.22 patterns), pgx v5, `log/slog`.

```
cmd/api/            main: config → DB connect (with retry) → migrations → seed → HTTP server, graceful shutdown
internal/config/    environment variables
internal/db/        pool, embedded SQL migrations (run on start), demo seed (60 cars, 90 days of history,
                    equipment, 5 promotions)
internal/car/       repository (SQL) → service → HTTP handlers
internal/promotion/ promotions: repository + handler
internal/httpx/     JSON helpers, CORS, request logging, panic recovery
```

All SQL is parameterized. Sort values are mapped through an allow-list.

### API

All JSON is snake_case. Prices are integer euros.

| Method + path | Response |
| --- | --- |
| `GET /api/v1/cars` | `{items, total, page, has_more}` |
| `GET /api/v1/cars/count` | `{count}`; takes the same filters as `/cars` |
| `GET /api/v1/cars/{id}` | car with `equipment`; `404` if it does not exist |
| `GET /api/v1/cars/{id}/price-history` | `[{date: "2026-12-20", price_eur}]`, oldest first |
| `POST /api/v1/cars/{id}/inquiries` | body `{message}` (max. 2000 characters) → `204`; `400` invalid, `404` unknown car, `409` sold car |
| `GET /api/v1/promotions` | active promotions in display order, each with its `car` (`null` if none or sold) |
| `GET /api/v1/makes` | `["Audi", …]` |
| `GET /api/v1/models?make=VW&make=BMW` | `["Golf", …]` |
| `GET /healthz` | `{status: "ok"}`, or `503` when the database is down |

Filters for `/cars` and `/cars/count`:

- `q`
- `make` and `model` (repeatable)
- `price_min`, `price_max`, `year_min`, `year_max`, `mileage_max`
- `fuel` (repeatable): `petrol|diesel|electric|hybrid`
- `transmission`: `manual|automatic`
- `sort`: `newest|price_asc|price_desc|mileage_asc`
- `page` (from 1), `page_size` (1–100, default 20)

Invalid values → `400 {error}`.

Car fields:

- `id`, `make`, `model`, `variant`
- `price_eur`, `previous_price_eur` (price 7 days ago, `null` if unchanged)
- `first_registration_year`, `mileage_km`, `fuel`, `transmission`, `power_ps`, `color`
- `city`, `distance_km` (nullable)
- `image_urls`, `description`
- `is_sold`, `listed_at` (RFC 3339)
- `consumption_l100km` (`null` for electric cars)
- `seller_type` (`private|dealer`), `seller_phone`
- `equipment` (only in `/cars/{id}`): `[{id, category, group, name}]`, category is
  `comfort|multimedia|safety|transmission|environment|extras|other`

The equipment catalogue (111 entries, German) is in `002_equipment.sql`. Inquiries are only stored in the `inquiries`
table; nothing forwards them to the seller yet. Demo phone numbers are reserved numbers that reach nobody.

Demo car photos are real, freely licensed photos from Wikimedia Commons (CC BY / CC BY-SA / CC0 / public
domain); authors and licenses are listed in [Docs/IMAGE_CREDITS.md](Docs/IMAGE_CREDITS.md).

Sold cars are left out of search and count. They are still available via `/cars/{id}`, for the watchlist and
the comparison.

## Run

### Backend with Docker

```sh
cp .env.example .env          # set POSTGRES_PASSWORD
docker compose up -d --build
curl http://localhost:8080/healthz
curl "http://localhost:8080/api/v1/cars?make=VW&sort=price_asc"
```

On the first start the API creates the tables and adds 60 demo cars. The data stays in the `db-data` volume.
`docker compose down -v` deletes it.

### Backend without Docker

You need a running PostgreSQL.

```sh
cd backend
DATABASE_URL="postgres://autofinder:secret@localhost:5432/autofinder?sslmode=disable" go run ./cmd/api
```

Environment variables:

| Variable | Default | Meaning |
| --- | --- | --- |
| `DATABASE_URL` | – (required) | PostgreSQL connection string |
| `PORT` | `8080` | HTTP port |
| `CORS_ORIGINS` | `*` | Comma-separated origins for Flutter web |
| `LOG_LEVEL` | `info` | `debug`, `info`, `warn` or `error` |
| `SEED` | `true` | Add demo cars, equipment and promotions where they are missing |

### App

The API address is set at build time with `API_BASE_URL` (default `http://localhost:8080`):

```sh
cd app
flutter pub get

# Android emulator: the host machine is 10.0.2.2
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080

# iOS simulator, web, desktop
flutter run --dart-define=API_BASE_URL=http://localhost:8080
flutter run -d chrome

# Real phone on the same Wi-Fi: use the LAN IP of your PC
flutter run --dart-define=API_BASE_URL=http://192.168.1.20:8080
```

Android debug builds allow plain HTTP (`android/app/src/debug/AndroidManifest.xml`). Release builds don't, so they
need an HTTPS API.

`SHARE_BASE_URL` (default `https://autofinder.app`) sets the link that «Teilen» copies.

## Tests

```sh
# App
cd app
flutter gen-l10n
dart run build_runner build -d
flutter analyze
flutter test

# Backend
cd backend
go vet ./...
go test ./...
```

What the tests cover:

- **App:**
  - bloc/cubit tests for all screens and global state (bloc_test + mocktail)
  - mapper round-trip
  - an API contract test that parses the exact JSON the Go handlers produce
  - `test/ui/layout_test.dart`, which renders every screen at 360 dp width and 130 % text size and fails on any overflow
- **Backend:**
  - query building: parameters, sort allow-list, paging
  - HTTP handlers with `httptest` and a fake store
  - seed data invariants
  - middleware
