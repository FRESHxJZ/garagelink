# GarageLink

GarageLink helps drivers find car parts and list parts for sale. The FlutterFlow export uses Flutter and Firebase. A buyer can enter a part and vehicle details on Home. A seller can add photos and a price, edit a listing, and mark it as sold.

[Open the web app](https://garage-link-m0hmmx.flutterflow.app/) · [FlutterFlow project](https://app.flutterflow.io/project/garage-link-m0hmmx) · [Scrum board](https://github.com/users/FRESHxJZ/projects/10) · [Developer wiki](https://github.com/FRESHxJZ/garagelink/wiki)

## What the export includes

- **Accounts** — Email and password, Google and Apple sign-in controls, profile setup and profile editing.
- **Search** — Vehicle and part filters, a location field and a search request to a Cloud Functions endpoint.
- **Listings** — Create, edit, delete or mark a part as sold.
- **Messages** — Conversation and chat screens with Firestore message reads.
- **Feedback** — An in-app survey that writes to Firestore.

[Issue #5](https://github.com/FRESHxJZ/garagelink/issues/5) describes the intended purchase journey. A seller marking an item as sold does not verify an in-app payment. The checked-in export does not establish a working checkout.

## Run locally

Use Flutter with Dart 3 and a configured Firebase project. Run these commands from the repository root, beside `pubspec.yaml`.

```sh
flutter pub get
flutter run -d chrome
```

Use a test account and a development backend for write tests. Check the Firebase configuration and search endpoint before creating data.

## Verify and build

```sh
flutter analyze
flutter test
flutter build web --release
```

The web build goes to `build/web/`. Configure the host to serve `index.html` for application routes. A successful build alone does not verify authentication, search or database access.

## Source map

| Area | Start here |
| --- | --- |
| Startup and routing | [main.dart](lib/main.dart) · [Routes](lib/flutter_flow/nav/nav.dart) |
| Pages | [Page exports](lib/index.dart) |
| Data and search | [Firestore models](lib/backend/schema) · [API client](lib/backend/api_requests/api_calls.dart) |
| Firebase | [Functions and rules](firebase) |

## Project documents

[Business plan](docs/BUSINESSPLAN.md) · [Personas](docs/PERSONAS.md) · [User research](docs/UserResearch.md) · [HEART metrics](docs/METRICS.md) · [A/B tests](docs/ABTEST.md) · [Test cases](docs/TESTCASES.md) · [Code of conduct](docs/CONDUCT.md)
