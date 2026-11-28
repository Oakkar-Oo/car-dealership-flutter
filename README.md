# Car Dealership — Flutter + Firebase

A college project (Pearson BTEC HND in Computing, GUSTO College, Yangon, unit Applied Programming and Design Principles, 2024).

A small app for a car dealership: staff can **add cars, see the list of cars, search by model, update details and remove cars**. The project focused on object-oriented design, the SOLID principles, design patterns and automated testing.

## Features
- Sign up and log in (Firebase Authentication)
- Add, list, search, edit and delete cars (Cloud Firestore)
- Prices typed with thousands separators (e.g. 12,345), handled by a custom input formatter

## Design
- **Repository pattern:** the `DataAccess` class groups the main database operations (add, read, update, delete) behind one class. Two screens (edit and search) still call Firestore directly; moving them behind `DataAccess` is what I'd tidy up today.
- **Clean code:** clear names (`DataAccess`, `EditCarScreen`, `addData`, `deleteData`), and every field on the car edit form is validated.
- **SOLID** and other design patterns are explained in the accompanying report with UML diagrams.

## Tests
- `test/unit_testing.dart`: unit tests for the thousands-separator formatter (formatting, empty input, non-numeric characters)
- `test/widget_test.dart`: a widget test that checks the login screen displays and accepts input
- `test/login_screen.dart`, `test/register.dart`: copies of the screen and formatter used by the tests

Run them with:
```bash
flutter test
```

## Run it
1. Install Flutter.
2. Create your own Firebase project and run `flutterfire configure` to generate `lib/firebase_options.dart` (not in this repo on purpose).
3. `flutter pub get`, then `flutter run`.

## Notes
- Firebase config files are excluded from the repo.
- Coursework project; kept close to how it was submitted.
