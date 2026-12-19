# Camp Discovery — Flutter Assignment 1

This project implements the Flutter layout tutorial idea and adds three navigable pages:
- Home page: destination image, title, location, rating, buttons and description.
- Call page: scrollable contact cards with names and phone numbers.
- Route page: route information and an image.
- Share page: destination information and an image.

## Open and run in VS Code

1. Extract the ZIP file.
2. Open the `flutter_camp_discovery` folder in VS Code.
3. Open the VS Code Terminal.
4. Run these commands:

```bash
flutter create .
flutter pub get
flutter run
```

`flutter create .` creates the platform folders (Android, Web, Windows, etc.) using the Flutter SDK installed on your computer. If asked whether to overwrite `lib/main.dart`, choose **No** / do not overwrite the existing source file.

To run in Chrome:

```bash
flutter run -d chrome
```

## Project structure

```text
flutter_camp_discovery/
├── assets/
│   └── images/
│       ├── camp_lake.jpg
│       ├── route_view.jpg
│       └── share_view.jpg
├── lib/
│   └── main.dart
├── .vscode/
│   └── settings.json
├── pubspec.yaml
└── README.md
```

## Important note

The contact names and phone numbers are sample demonstration data for the assignment. Replace them with verified contacts if you intend to use the app in real life.
