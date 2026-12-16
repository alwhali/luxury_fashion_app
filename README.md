# Luxury Fashion App

A Flutter e-commerce application for browsing and purchasing luxury fashion products. The app features a product catalog, a multi-step checkout flow, shipping address management, and credit card payment integration.

---

## Overview

**What the project does**

Luxury Fashion App is a Flutter-based mobile and web application that lets users browse a catalog of fashion products, view product details, adjust quantities, enter a shipping address, select a shipping and payment method, and place an order. It includes a custom design system (colors, typography, and reusable widgets) and a success-payment confirmation dialog with a purchase-rating feature.

**Who it is for**

- Developers looking for a reference Flutter shopping-app structure.
- Contributors extending a fashion/e-commerce Flutter UI.

**Main goals**

- Provide a clean product browsing experience with a category grid.
- Implement a multi-step checkout flow (cart → shipping → payment → confirmation).
- Manage shipping addresses with form validation.
- Integrate credit card entry via the `flutter_credit_card` package.

**Key capabilities**

- Product catalog with images, names, prices, and descriptions (hardcoded sample data).
- Two product categories ("HAE BY HAEKIM" and "black collection").
- Quantity counter with increment/decrement/clear (state managed with `provider`).
- Multi-step checkout: checkout → shipping address → payment method → confirmation.
- Shipping address add/edit with validation (required fields).
- Credit card payment form UI.
- Order total calculation based on product price and quantity.
- Success payment dialog with emoji-based purchase rating.
- Custom reusable UI components (buttons, input fields, credit card widget, product cards, address widget, dividers, headers).
- Custom design tokens: `AppColors` and `AppStyle` classes.
- Custom fonts: Tenor Sans and Abhaya Libre.
- SVG and PNG asset support.

## Features

### Catalog & Browsing

- Home screen with "October Collection" hero section
- Product grid (sliver grid) with 10 sample products
- Category list with two categories

### Shopping & Checkout

- Product quantity counter (increment / decrement / clear)
- Multi-screen checkout flow (Checkout → Checkout 2 → Checkout 3)
- Shipping address management (add, view, edit) with form validation
- Shipping method selection (Pickup at store — Free)
- Credit card payment method screen
- Order total calculation

### Confirmation

- Success payment dialog with payment ID
- Purchase rating (disappointed / happy / in love emojis)
- "Submit" and "Back to home" actions

### UI & Design

- Custom `AppColors` and `AppStyle` design system
- Reusable widgets: button, input field, credit card widget, product cards, address widget, line widget, header, pill widget, section label
- Custom fonts (Tenor Sans, Abhaya Libre)
- SVG and PNG image assets
- Social media icons and contact footer


## Tech Stack

| Category | Technology | Version / Source |
|---|---|---|
| Framework | Flutter | SDK (>=3.44.0 per `pubspec.lock`) |
| Language | Dart | ^3.13.7 (`pubspec.yaml` environment) |
| State management | provider | ^6.1.5+1 |
| Routing | `MaterialPageRoute` / `Navigator.push` | Flutter SDK (no external routing package) |
| UI toolkit | Material Design + Cupertino icons | `cupertino_icons` ^1.0.8 |
| SVG images | flutter_svg | ^2.5.1 |
| Credit card UI | flutter_credit_card | ^4.1.0 |
| Spacing helper | gap | ^3.1.0 |
| App launcher icons | flutter_launcher_icons | ^0.14.4 (dev dependency) |
| Linting / analysis | flutter_lints | ^6.0.0 (dev dependency), `analysis_options.yaml` |
| Testing | flutter_test | SDK (dev dependency) |
| Fonts | Tenor Sans, Abhaya Libre | `assets/fonts/` |
| Images | PNG / SVG | `assets/products/`, `assets/cover/`, `assets/svgs/` |

## Project Architecture

The project follows a simple, flat feature-based structure rather than a formal Clean Architecture. There is no separate data/domain/presentation layering, no dependency injection container, and no networking or database layer.

**Layer responsibilities**

- **Entry point** (`lib/main.dart`): Bootstraps the app with a `MaterialApp`, sets the theme (`ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple))`), disables the debug banner, and sets `HomeScreen` as the home route.
- **Design system** (`lib/core/utils/`): `app_color.dart` defines `AppColors` (color constants); `app_style.dart` defines `AppStyle` (shared `TextStyle` constants using the Tenor Sans and Abhaya Libre fonts).
- **Reusable UI** (`lib/core/utils/widgets/`): Stateless/stateful widgets shared across screens (buttons, input fields, credit card widget, product cards, address widget, dividers, headers, pill widget, section label, line widget).
- **Data models** (`lib/models/`): Plain Dart classes holding hardcoded sample data.
  - `product_model.dart` — `ProductModel` with a static `products` list (10 products).
  - `category_model.dart` — `CategoryModel` with a static `categorys` list (2 categories).
  - `address_model.dart` — `AddressModel` with `fromMap`/`toMap` serialization helpers.
- **Screens** (`lib/screens/`): Each screen is a Flutter widget. The checkout screen holds its state logic inline (`logic/provider.dart` defines a `Counter` class using `ChangeNotifier`).

**Dependency flow**

`main.dart` → `HomeScreen` / feature screens → shared widgets in `core/utils/widgets/` → design tokens in `core/utils/` → data models in `models/`. State is scoped locally with `provider` (`ChangeNotifierProvider`/`Consumer<Counter>`) inside the checkout screen only.

**Feature organization**

Features are organized by screen under `lib/screens/`, with screen-specific logic grouped in a `logic/` subfolder (e.g., `checkout_screen/logic/provider.dart`) and UI in a `ui/` subfolder.

**Note:** This repository does not implement Clean Architecture, a DI container, a networking/API layer, a local database, or secure storage. Data is hardcoded in the model classes.

## Project Structure

```
lib/
├── main.dart
├── core/
│   └── utils/
│       ├── app_color.dart          # AppColors design tokens
│       ├── app_style.dart          # AppStyle text styles
│       └── widgets/                # Reusable UI widgets
│           ├── custom_appbar.dart
│           ├── custom_button.dart
│           ├── custom_credit_card_widget.dart
│           ├── custom_input_field.dart
│           ├── custom_line_widget.dart
│           ├── custom_pill_widget.dart
│           ├── section_label_widget.dart
│           ├── custom_header_of_body.dart
│           ├── client_adress-widget.dart
│           ├── product_card_widget.dart
│           ├── product_card_checkout_widget.dart
│           ├── order_card_checkout_widget.dart
│           ├── total_price_widget.dart
│           ├── grid_view_products_widget.dart
│           ├── sliver_grid_products_widget.dart
│           └── sliver_list_category_widget.dart
├── models/
│   ├── product_model.dart          # Product data + static sample list
│   ├── category_model.dart         # Category data + static sample list
│   └── address_model.dart          # Address model + fromMap/toMap
├── screens/
│   ├── home_screen.dart            # Home / catalog screen
│   ├── success_payment_dailog.dart # Payment success dialog
│   ├── checkout_screen/
│   │   ├── ui/checkout_screen.dart
│   │   └── logic/provider.dart     # Counter state (provider)
│   ├── checkout2_screen/ui/checkout2_screen.dart
│   ├── checkout3_screen/ui/checkout3_screen.dart
│   ├── add_shipping_adress_screen/ui/add_shipping_adress_screen.dart
│   └── payment_method/ui/payment_method.dart
test/
└── widget_test.dart                # Single widget smoke test
android/                            # Android native project (Gradle Kotlin DSL)
web/                                # Web project
assets/
├── cover/
├── fonts/                          # Tenor Sans, Abhaya Libre
├── logo/
├── products/
├── screen_shots/                   # App screenshots
├── svgs/
└── texts/
```

**Directory responsibilities**

- `lib/main.dart` — App entry point and root `MaterialApp`.
- `lib/core/utils/` — Design tokens (colors, text styles).
- `lib/core/utils/widgets/` — Reusable UI components shared across screens.
- `lib/models/` — Data model classes and hardcoded sample data.
- `lib/screens/` — App screens, organized by feature with `ui/` and `logic/` subfolders.
- `test/` — Unit/widget tests.
- `android/` — Android-native Gradle project (Kotlin DSL `build.gradle.kts`).
- `web/` — Web build output/config.
- `assets/` — Bundled images, fonts, SVGs, and screenshots.

## Prerequisites

Only required tools are listed:

- Flutter SDK (compatible with Dart SDK ^3.13.7 / Flutter >=3.44.0)
- Dart SDK
- Git

Platform-specific tooling is only needed if building for that platform:
- Android Studio (for Android builds)
- Xcode (not applicable — the `ios/` directory is not present in this repository)

"iOS, Windows, Linux, and macOS" native project folders are **not found in the repository** (only `android/` and `web/` exist), so their respective toolchains are not required to work with this repository as-is.

## Installation

### Clone

```bash
git clone <repository-url>
cd luxury_fashion_app
```

### Install dependencies

```bash
flutter pub get
```

### Generate code

Code generation is **not found in the repository**. There is no `build_runner`, `json_serializable`, `freezed`, or other code-generation tooling configured, so no generation step is required.

### Run

```bash
flutter run
```

## Build

Only build commands applicable to the platforms present in this repository are listed. The `android/` and `web/` directories exist; `ios/`, `windows/`, `linux/`, and `macos/` project folders do not exist in this repository.

```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# Web
flutter build web
```

Run the app on an available device:

```bash
flutter run
```

"flutter build ios", "flutter build macos", "flutter build windows", and "flutter build linux" are **not applicable** because the corresponding native project folders are not present in the repository.


## Configuration

### Environment variables

Environment variables / `.env` files are **not found in the repository**. There is no `.env`, `.env.example`, or secrets-management configuration.

### Firebase setup

Firebase is **not found in the repository**. There are no Firebase dependencies, no `google-services.json`, no `GoogleService-Info.plist`, and no Firebase configuration files.

### Build flavors

Build flavors are **not found in the repository**. The project uses a single default build configuration.

### API configuration

There is no networking/API layer and no API configuration. Product, category, and address data are hardcoded in `lib/models/`. No API keys or endpoints exist in the repository.

### Secrets management

No secrets management is configured. Never commit secrets to this repository; none are present.

## Usage

Workflows described below are those actually used by the repository.

### Start the project

1. Install dependencies: `flutter pub get`
2. Run the app: `flutter run`
3. The app launches on `HomeScreen`, showing the product catalog.

### Add a new screen

1. Create a new Dart file under `lib/screens/` (or a new `feature_screen/ui/` folder following the existing checkout pattern).
2. Build the screen as a Flutter `StatelessWidget` or `StatefulWidget`.
3. Use shared widgets from `lib/core/utils/widgets/` and design tokens from `lib/core/utils/app_color.dart` and `lib/core/utils/app_style.dart`.
4. Navigate to it with `Navigator.push(context, MaterialPageRoute(builder: (context) => NewScreen()))` (the repository uses `MaterialPageRoute`; there is no named routing or external router).

### Create API services

Not applicable — there is no networking/API layer in the repository. Data is hardcoded in the model classes under `lib/models/`.

### Add localization

Localization (intl / `l10n.yaml`) is **not found in the repository**. All text is hardcoded in English.

### Add assets

1. Place files under the appropriate `assets/` subfolder (`assets/products/`, `assets/svgs/`, `assets/cover/`, etc.).
2. Declare the asset directory in the `flutter.assets` section of `pubspec.yaml` (existing entries: `assets/cover/`, `assets/fonts/`, `assets/logo/`, `assets/products/`, `assets/svgs/`, `assets/texts/`).
3. Reference assets in code with `Image.asset('assets/...')` or `SvgPicture.asset('assets/...')`. Note: some image paths in `product_model.dart` use `assest/products/...` (a typo) and should be corrected to `assets/products/...`.

### Add dependencies

1. Add the package to the `dependencies` section of `pubspec.yaml`.
2. Run `flutter pub get`.
3. Import and use the package in Dart code. Existing direct dependencies: `cupertino_icons`, `flutter_credit_card`, `flutter_svg`, `gap`, `provider`.

## Data Storage

No persistent data-storage solution is implemented in the repository. The following are **not found**: Hive, Isar, SQLite, Drift, SharedPreferences, secure storage, Firebase, ObjectBox.

Data handling in the repository:

- **Product and category data**: Hardcoded static lists in `lib/models/product_model.dart` and `lib/models/category_model.dart`.
- **Address data**: `lib/models/address_model.dart` provides `fromMap`/`toMap` helpers for map serialization, but no persistent storage backend is wired up. Addresses are held in memory and passed between screens via `Navigator.pop(context, addressModel)`.
- **Cart quantity**: Managed in-memory by the `Counter` provider (`ChangeNotifier`) in `lib/screens/checkout_screen/logic/provider.dart`; reset when the checkout screen is disposed.

## Assets

Assets are declared in `pubspec.yaml` under `flutter.assets`:

- `assets/cover/` — Hero/cover images (e.g., `image 20.png`, `Rectangle 440.png`, `Rectangle 441.png`)
- `assets/fonts/` — Font files:
  - `Tenor_Sans/TenorSans-Regular.ttf` (registered as "Tenor Sans")
  - `Abhaya_Libre/AbhayaLibre-Bold.ttf` (registered as "AbhayaLibre")
- `assets/logo/` — `Logo.svg`, `Open Fashion Editorial Logo.png` (also used for `flutter_launcher_icons`)
- `assets/products/` — Product images (`Rectangle 344.png`, `Rectangle 344-1.png` … `Rectangle 344-5.png`)
- `assets/svgs/` — SVG icons and illustrations (social media, payment cards, delivery, emojis, decorative vectors, etc.)
- `assets/screen_shots/` — App screenshots (`Screenshot_1.png` … `Screenshot_11.png`, `Screenshot_2png`)
- `assets/texts/` — Declared in `pubspec.yaml`; no files were found in this directory in the repository

Note: Image paths referenced in `product_model.dart` and `category_model.dart` use `assest/products/...` and `assest/cover/...` (missing the second "s"). These paths will not resolve until corrected to `assets/products/...` and `assets/cover/...`.


## Testing

### Unit Tests

No dedicated unit test files were found in the repository.

### Widget Tests

One widget test exists:

- `test/widget_test.dart` — A basic Flutter widget test (a generic counter smoke test using `flutter_test`).

### Integration Tests

No `integration_test/` directory or integration tests were found in the repository.

### Test command

```bash
flutter test
```

## Code Quality

### Lint rules

Static analysis is configured via `analysis_options.yaml`:

- Includes `package:flutter_lints/flutter.yaml` (recommended Flutter lints).
- Analyzer excludes: `build/**`, `android/**`, `web/**`.
- No custom lint rules are enabled or disabled in the `linter.rules` section.

Run static analysis:

```bash
flutter analyze
```

### Formatting

No formatter configuration file (`.dart_tool/flutter_format` / `.editorconfig` override) was found. The project relies on the default Dart/Flutter formatter.

### Recommended development workflow

1. Make code changes.
2. Run `flutter analyze` to check for lint/analysis issues.
3. Run `flutter test` to execute the widget test.
4. Run `flutter run` to verify the app on a device/emulator.

## Performance Notes

No explicit performance optimizations (caching, lazy loading, pagination, image optimization, code splitting) were found in the repository. All product data is hardcoded in-memory lists, and images are loaded directly from assets.

## Screenshots
The repository includes app screenshots in `assets/screen_shots/`:

- **Home screen**: Home screen
- <img src="assets/screen_shots/Screenshot_1.png" width ="300" height ="500">
- <img src="assets/screen_shots/Screenshot_2.png" width ="300" height ="500">
- <img src="assets/screen_shots/Screenshot_3.png" width ="300" height ="500">
- <img src="assets/screen_shots/Screenshot_4.png" width ="300" height ="500">
- **Checkout screen 1**: 
- <img src="assets/screen_shots/Screenshot_5.png" width ="300" height ="500">
- **Add Address Screen**: 
- <img src="assets/screen_shots/Screenshot_6.png" width ="300" height ="500">
- **Payment method**: 
- <img src="assets/screen_shots/Screenshot_7.png" width ="300" height ="500">
- <img src="assets/screen_shots/Screenshot_8.png" width ="300" height ="500">
- <img src="assets/screen_shots/Screenshot_9.png" width ="300" height ="500">
- **Checkout screen 2**: 
- <img src="assets/screen_shots/Screenshot_10.png" width ="300" height ="500">
- **Payment success dialog screen **: 
- <img src="assets/screen_shots/Screenshot_11.png" width ="300" height ="500">

---

[Home screen](./assets/screen_shots/Screenshot_1.png)

Placeholder descriptions for the sections below cannot be verified from the repository:

| Screen | Status |
|---|---|
| Splash | Not found in the repository |
| Login | Not found in the repository |
| Home | Screenshot files exist; content not verified |
| Dashboard | Not found in the repository |
| Settings | Not found in the repository |
| Feature screens | Screenshot files exist; content not verified |


## Roadmap

No roadmap, TODO tracking, or future-planning documentation was found in the repository. This section is omitted.

## Known Limitations

The following limitations are based on code evidence in the repository:

- No persistent storage: product, category, and address data are held in memory only.
- No networking/API layer: all data is hardcoded in model classes.
- No authentication: there is no login, register, or forgot-password flow.
- No Firebase, notifications, analytics, or localization configured.
- Platform support is limited to Android and Web; `ios/`, `windows/`, `linux/`, and `macos/` project folders are not present.
- Some asset paths in `lib/models/product_model.dart` and `lib/models/category_model.dart` use `assest/...` (typo) instead of `assets/...` and will fail to resolve images.
- The widget test in `test/widget_test.dart` is a generic counter smoke test that does not correspond to the app's actual UI (`find.text('0')`, `Icons.add`), so it may not pass against the current `HomeScreen`.
- No CI/CD configuration (`.github/` folder not found).
- No `LICENSE`, `CONTRIBUTING.md`, or `CHANGELOG.md` files present.

## FAQ

Not enough repository information exists to generate a meaningful FAQ. This section is omitted.

## Contributing

No `CONTRIBUTING.md` file was found in the repository. The following is a generic GitHub contribution workflow:

1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/your-feature-name`).
3. Make your changes.
4. Run `flutter analyze` and `flutter test` to verify code quality and tests.
5. Commit your changes (use clear, descriptive commit messages).
6. Push to your fork (`git push origin feature/your-feature-name`).
7. Open a Pull Request against the main branch.
8. Participate in code review and address review feedback.

Branch naming, commit conventions, and pull-request templates are not defined in the repository.

## License

No `LICENSE` file was found in the repository.

> This project currently has no LICENSE file.

## Acknowledgments

Major frameworks, libraries, and open-source projects used by this repository (from `pubspec.yaml` / `pubspec.lock`):

- [Flutter](https://flutter.dev/) — UI toolkit SDK
- [Dart](https://dart.dev/) — Programming language
- [provider](https://pub.dev/packages/provider) — State management
- [flutter_svg](https://pub.dev/packages/flutter_svg) — SVG rendering
- [flutter_credit_card](https://pub.dev/packages/flutter_credit_card) — Credit card UI widget
- [gap](https://pub.dev/packages/gap) — Spacing widget
- [cupertino_icons](https://pub.dev/packages/cupertino_icons) — Cupertino icons
- [flutter_lints](https://pub.dev/packages/flutter_lints) — Lint rules
- [flutter_launcher_icons](https://pub.dev/packages/flutter_launcher_icons) — Launcher icon generator

Font assets:
- [Tenor Sans](https://fonts.google.com/specimen/Tenor+Sans)
- [Abhaya Libre](https://fonts.google.com/specimen/Abhaya+Libre)

## Contact

No contact information (email, website, or maintainer details) was found in the repository metadata. This section is omitted.


