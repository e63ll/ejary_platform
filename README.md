# Ejary Platform — GetX + Clean Architecture

A complete rental platform app (properties for rent) built with **GetX** and
**Clean Architecture** (Repository Pattern), featuring Bindings, Middleware,
GetStorage persistence, AR/EN localization and dark/light themes.

## Features

- **Auth**: login / register (simulated backend persisted in GetStorage)
- **Home**: property list with live search + type filters (Apartment / Villa / Studio)
- **Details**: full property info, favorite toggle, booking actions
- **Favorites**: persisted across app restarts
- **Settings**: dark/light theme + English/Arabic (full RTL support)
- **Profile**: signed-in user info + logout
- **Route guard**: `AuthMiddleware` protects the main shell & details

## Architecture (Clean Architecture)

```
lib/
├── main.dart                        # GetStorage init + GetMaterialApp wiring
├── core/
│   ├── services/storage_service.dart    # GetStorage wrapper (keys & access)
│   ├── theme/                           # Light/dark themes + ThemeService
│   └── utils/                           # Formatters & validators
├── app/
│   ├── bindings/                        # InitialBinding + route bindings
│   ├── middlewares/auth_middleware.dart # Route guard (token check)
│   ├── routes/                          # AppRoutes + AppPages
│   └── translations/                    # en_US + ar_SA
├── domain/                              # Pure Dart — no Flutter imports
│   ├── entities/                        # PropertyEntity, UserEntity
│   ├── repositories/                    # Abstract contracts
│   ├── usecases/                        # Login, Register, GetProperties, GetById
│   └── exceptions/                      # AuthException (translation codes)
├── data/
│   ├── models/                          # PropertyModel, UserModel (JSON)
│   ├── datasources/                     # Simulated remote data sources
│   └── repositories/                    # Repository implementations
└── features/
    ├── splash/  auth/  home/  favorites/  settings/  profile/  main/
    └── (each feature: controllers/ + views/)
```

## How to run

```bash
flutter pub get
flutter run
```

## Demo account

- **Email:** `demo@ejary.com`
- **Password:** `123456`

Or create a new account via the Register screen — it is stored locally and
can be used to log in afterwards.

## Tests

```bash
flutter test
```
