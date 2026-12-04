<div align="center">
  <img src="assets/mascot/veylo_logo.png" alt="Veylo logo" width="140" />

  # Veylo
  ### Your Friendly Digital Guardian
  **PAUSE. UNDERSTAND. ACT.**

  [![Flutter](https://img.shields.io/badge/Flutter-Android-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
  [![GetX](https://img.shields.io/badge/GetX-state%20%2B%20DI-8A2BE2?style=for-the-badge)](https://pub.dev/packages/get)
  [![Android](https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com)
</div>

---

## About

Veylo is an Android safety companion for the moment before a suspicious link, message, or APK is opened. It gives a calm, explainable verdict and a next safe action instead of an unexplained warning.

The MVP runs heuristic analysis and OCR on-device. It does not claim that a clean pattern guarantees safety, and it does not replace a bank, police, or platform report.

## Product flow

1. **Paste or scan** a link, message, or screenshot.
2. **Hold and inspect** while Veylo checks observable patterns.
3. **Understand the evidence** behind a Safe, Caution, or Danger verdict.
4. **Act safely** with response guides for OTP, money transfer, APK offers, impersonation, and account takeover scenarios.

## Features

- Local URL heuristics: risky TLDs, shorteners, IP hosts, punycode, lookalike brands, redirects, APK links, and suspicious file extensions.
- Local message heuristics: urgency, secret-code requests, money requests, prize lures, APK installation requests, and secrecy pressure.
- Veylo Lens: on-device text recognition from a gallery image.
- Evidence-based result screen with verdict, score context, detected signals, and response guide.
- Shield: user-controlled clipboard check while Veylo is open. It is not a system-wide blocker.
- Share intake: send a link or message from any app to Veylo through the Android share sheet and it opens in hold-and-inspect.
- Local history stored on the device.
- Mascot expressions mapped to the state: friendly, safe, suspicious, danger, and wave.

## Architecture

```text
lib/
├── app/                 # routes, bindings, app shell
├── core/
│   ├── design/          # colors, spacing, radius, typography, theme
│   ├── presentation/    # semantic verdict styling
│   └── widgets/         # reusable UI components
├── data/
│   ├── analyzers/       # local URL and text heuristics
│   ├── content/         # response guides
│   ├── models/          # scan, evidence, verdict models
│   └── services/        # storage, history, Shield, scanning
└── features/            # onboarding, home, hold, Lens, result, guides
```

State and dependency injection use **GetX**. Design values are centralized in `lib/core/design/` and reusable components consume those tokens instead of hard-coded layout values.

## Run locally

```bash
git clone https://github.com/Nandra-png/veylo.git
cd veylo
flutter pub get
flutter analyze
flutter test
flutter run
```

Build a debug APK:

```bash
flutter build apk --debug
```

## Verification

- `flutter analyze`
- `flutter test`
- `flutter build apk --debug`

## Branch model

`main` holds releases and `dev` holds integration. Feature work happens on `feat/`, `fix/`, `test/`, `docs/`, `style/` and `chore/` branches merged into `dev` with `--no-ff`. See [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md).

## Scope and limitations

Veylo's analyzer reads link and message patterns only. It does not fetch or sandbox remote pages, prove the identity of a sender, guarantee a verdict, or stop every other Android app from opening a link. Clipboard monitoring is foreground/user-controlled because ordinary Android apps cannot silently read clipboard content in the background.

## License

This project is private and not currently licensed for redistribution.
