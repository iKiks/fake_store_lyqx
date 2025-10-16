# Fake Store LYQX — Flutter E‑Commerce App

This is a clean-architecture Flutter E‑Commerce test project that replicates the provided Figma design and integrates with the Fake Store API.

APK: The release APK is attached with this submission.

Figma: The UI was replicated 100% according to the design.

Links:
- Figma: https://www.figma.com/design/3aiy97FCil69hNohf8w9AU/Fake-Store-LYQX?node-id=0-1
- API: https://fakestoreapi.com/

## Features

- Welcome & Login
	- Validates inputs, with show/hide password
	- Calls POST login using Fake Store API (credentials from spec) and persists the logged-in user

- Product Listing
	- Fetches products from GET /products via Dio
	- Displays title, image, category, price, rating
	- Infinite scroll / lazy loading (loads more on scroll)

- Product Details
	- Shows full product details (image, title, category, description, rating, rating count)
	- Add to cart button fixed at the bottom bar

- Cart Management
	- Add/remove items; update quantity
	- Cart total price displayed and live-updated
	- Handles backend’s non-persistent behavior by merging server and locally cached cart

- Optional: Wishlist (Local Storage)
	- Add/remove favorites
	- View favorites list
	- Stored locally using SharedPreferences

## Architecture

The app uses a layered, clean architecture:

- data: DTO/models, remote data sources (Dio), repository implementations
- domain: entities, repository interfaces, use cases (fpdart Either for errors)
- presentation: BLoC (flutter_bloc) and UI widgets/screens

Dependency Injection:
- get_it + injectable with code generation
- All core services (ApiClient, repositories, usecases, blocs) registered in a module

Routing:
- GoRouter with a shell for the bottom navigation and nested routes

State Management:
- BLoC for product listing, product details, login, and cart; wishlist uses storage helpers

Storage:
- SharedPreferences via an `AppStorage` helper for wishlist, user session, and cart cache

Barrel Imports:
- A central `lib/lyqx_core.dart` barrel re-exports common modules to keep feature files concise

## Tech Stack

- Flutter/Dart
- Dio — HTTP client
- flutter_bloc — BLoC state management
- get_it + injectable — DI
- go_router — routing
- shared_preferences — local storage
- fpdart — functional `Either` for error handling

## How to Run

Prerequisites:
- Flutter SDK (stable channel)
- Dart SDK (bundled with Flutter)

Install dependencies:
```
flutter pub get
```

Run the app (example):
```
flutter run
```

Build a release APK:
```
flutter build apk --release
```

## API Endpoints Used

- POST /auth/login or equivalent flow using users from https://fakestoreapi.com/users
- GET /products — listing and pagination (client-side incremental)
- GET /products/{id} — details
- GET /carts/{id}, GET /carts/user/{userId}, POST /carts, PUT /carts/{id}, DELETE /carts/{id}

## Notes on Cart Behavior

Fake Store API is non-persistent for some cart operations. The Cart BLoC merges items returned by the backend with locally cached items (per user) so the user experience remains consistent across sessions.

## Credentials (from task spec)

```
email: john@gmail.com
username: johnd
password: m38rmF$
```

## Time Estimate

- Implementation + wiring + DI + state management: ~8–12 hours
- Visual polish & responsive tweaks to match Figma 100%: ~2–4 hours
- Optional wishlist + persistence + QA: ~2–3 hours

Total: ~12–19 hours depending on environment setup and review cycles.

## Optional: Loom Video

A Loom walkthrough of the app structure, flows, and architectural decisions will be provided.

