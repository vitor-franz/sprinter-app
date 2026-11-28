# Sprinter App

Sprinter is a social fitness platform for people who run, ride, walk or do any other outdoor activity.
The goal is to make it easy to record each session, understand how your performance evolves over time
and share your activities with other people.

The platform is built around a few core ideas:

- **Activity tracking:** start an activity, record it while you move and save it when you finish.
- **Performance insights:** follow your progress across sessions instead of looking at each one in isolation.
- **Sharing:** show your activities to others and keep up with theirs.

This repository is the **Flutter Android client**. It is the part of Sprinter that users interact with:
it provides the screens, validates input before sending it, keeps the user signed in between sessions and
remembers preferences such as language and theme. The app is available in English, Portuguese and Spanish.

## Backend

All of the platform's data — accounts, authentication and activities — is handled by the Sprinter API,
which lives in its own repository:

**[Gsdagustavo/sprinter-api](https://github.com/Gsdagustavo/sprinter-api)**

The app doesn't work on its own: login, registration and every other feature that depends on data need the
API to be running and reachable from the device. Follow the API's README to set it up (including its
database) before running the app.

The app doesn't have a hardcoded server address. The API URL is passed at build time, which makes it easy
to point the same code at a local API during development or at a deployed one.

## Requirements

- **Flutter SDK** — see the `environment` section of `pubspec.yaml` for the supported Flutter and Dart
  versions. Run `flutter doctor` to check that your setup is complete.
- **Android SDK** — installed through Android Studio or the command-line tools.
- **An Android device** — an emulator created in Android Studio, or a physical device with USB debugging
  enabled.
- **A running Sprinter API instance** — see [Backend](#backend).

## Running Locally

1. **Start the backend.** Bring up the API's dependencies (such as the database) and run the Sprinter API.
   Note the port it is listening on.

2. **Install packages:**

   ```bash
   flutter pub get
   ```

3. **Run the app**, passing the API URL through `--dart-define`:

   ```bash
   flutter run --dart-define="baseURL=<API_URL>"
   ```

   The URL depends on where the app is running:

   | Target | API URL | Why |
   | --- | --- | --- |
   | Android emulator | `http://10.0.2.2:<PORT>` | `10.0.2.2` is the emulator's alias for your computer's `localhost`. |
   | Physical device | `http://<your-local-ip>:<PORT>` | The device must be on the same network as your computer. |

   If more than one device is connected, list them and pick one:

   ```bash
   flutter devices
   flutter run -d <device_id> --dart-define="baseURL=<API_URL>"
   ```

### Troubleshooting

- **Requests fail or the app reports no connection:** check that the API is running, that the port in
  `baseURL` is correct and, on a physical device, that your computer's firewall allows connections on that
  port.
- **Nothing happens when logging in after changing `baseURL`:** `--dart-define` values are compiled into
  the app, so stop it and run `flutter run` again — hot reload doesn't pick up the new value.

## Quality Checks

The project uses Flutter's recommended lints and also requires documentation on every public member
(see `analysis_options.yaml`). Run the analyzer before opening a pull request:

```bash
flutter analyze --fatal-infos
```

The same check runs on GitHub Actions for every push and pull request to `master`, and fails on any issue,
including infos.

## License

This project is intended for educational and development purposes.
