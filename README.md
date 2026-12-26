![Flutter CI](https://github.com/Amna-Kalsoom/HomeBites/actions/workflows/flutter-ci.yml/badge.svg)
# question2

A new Flutter project.

## Firebase setup

The app uses Firebase Authentication and Cloud Firestore for account profiles.
Before testing sign up:

1. In Firebase Console, enable **Email/Password** under Authentication sign-in
   providers.
2. Deploy the user-profile rules from the project root:

   ```powershell
   firebase deploy --only firestore:rules
   ```

3. Confirm `lib/firebase_options.dart` and the Android
   `google-services.json` belong to the Firebase project configured for this
   app.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
