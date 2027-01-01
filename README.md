# MediCare

A Flutter medicine reminder app organized with feature-based Clean Architecture.

## Architecture

```text
lib/
├── app/                 # App widget and GetIt dependency setup
├── core/                # Shared theme, colors, and widgets
└── features/
    ├── auth/            # Splash, login, and registration screens
    ├── calendar/        # Calendar screen
    ├── medicine/
    │   ├── data/        # Local data source and repository implementation
    │   ├── domain/      # Medicine entity, repository contract, and use cases
    │   └── presentation/# Screens and Provider state
    ├── notifications/   # Reminder screen
    └── profile/         # Profile and settings screen
```

The medicine feature follows **Presentation → Domain ← Data**. Screens use
`MedicineProvider`, which calls domain use cases. Those use cases depend on the
`MedicineRepository` contract, implemented by the data layer. GetIt wires the
dependencies, and Provider exposes state to the UI.

Medicine entries currently use an in-memory data source: entries are available
while the app is running and are not persisted after it closes.

## Development

Run static analysis and widget tests:

```sh
flutter analyze
flutter test
```
