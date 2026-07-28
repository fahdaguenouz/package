# Secure Notes

Secure Notes is a Flutter application that allows users to securely store, edit, and manage their personal notes. It features a clean, responsive UI and utilizes local storage to keep your data private and accessible offline.

## Package Architecture

This project was built with a modular architecture to promote code reusability. The database layer and the `Note` data model have been extracted into a standalone, independent local Flutter package called `note`. 

By decoupling the database logic from the UI, the `note` package can be easily shared and imported into any other Flutter project that requires local note storage.

### How the Package Was Created

The local `note` package was generated using the following Flutter CLI command:

```bash
flutter create --template=package note
```

This command scaffolds a standard Dart package structure, which was then configured to use `sqflite` for SQLite database management. 

The package is imported into the main application via a local path dependency in the `pubspec.yaml`:

```yaml
dependencies:
  note:
    path: ./note
```

## Features

- **Local Storage:** All notes are saved securely on the device using SQLite (via the `note` package).
- **CRUD Operations:** Full support for creating, reading, updating, and deleting notes.
- **Biometric Security:** Integration with `local_auth` to protect access to the notes.
- **Localization:** Supports multiple languages including English and Spanish.

## Getting Started

To run this project locally:

1. Clone the repository.
2. Fetch the dependencies for both the main app and the local package:
   ```bash
   flutter pub get
   ```
3. Run the app on your preferred emulator or connected device:
   ```bash
   flutter run
   ```
