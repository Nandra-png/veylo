<div align="center">
  <img src="assets/mascot/veylo_logo.png" alt="Veylo logo" width="160" />

  # Veylo
  ### Your Friendly Digital Guardian
  **PAUSE. UNDERSTAND. ACT.**

  [![Flutter](https://img.shields.io/badge/Flutter-3.50.1-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.14.0-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
  [![GetX](https://img.shields.io/badge/GetX-4.7.2-8A2BE2?style=for-the-badge)](https://pub.dev/packages/get)
  [![Android](https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com)
  [![ML Kit](https://img.shields.io/badge/Google%20ML%20Kit-On--device%20OCR-FBBC04?style=for-the-badge&logo=google&logoColor=202124)](https://developers.google.com/ml-kit/vision/text-recognition)
</div>

---

## Meet Veylo

A link arrives. It looks fine. That is the exact moment people lose money.

Veylo is an Android safety companion for the moment before a suspicious link, message, or APK gets opened. It does not throw a cold red screen at you. It pauses with you, shows what it noticed, then hands you the next safe move.

<div align="center">
  <img src="assets/mascot/mascot_main.png" alt="Veylo mascot greeting" width="165" />
  <img src="assets/mascot/mascot_suspicious.png" alt="Veylo mascot inspecting a suspicious link" width="165" />
  <img src="assets/mascot/mascot_safe.png" alt="Veylo mascot showing a safe result" width="165" />
  <img src="assets/mascot/mascot_danger.png" alt="Veylo mascot warning about danger" width="165" />
</div>

> Veylo is the pause between “I should open this” and “now I understand what it asks me to do.”

The MVP runs heuristic analysis and OCR on-device. A clean pattern is not proof of safety, and Veylo does not replace a bank, police, or platform report.

## The people behind Veylo

Three people, one direction: make the safe choice feel obvious.

<div align="center">
  <table>
    <tr>
      <td align="center" width="33%">
        <img src="assets/team/fahri-mauludy.jpeg" alt="Fahri Mauludy, Product Lead" width="185" /><br />
        <b>Fahri Mauludy</b><br />
        Product Lead
      </td>
      <td align="center" width="33%">
        <img src="assets/team/ariiq-ammar.jpeg" alt="Ariiq Ammar, Designer" width="185" /><br />
        <b>Ariiq Ammar</b><br />
        Designer
      </td>
      <td align="center" width="33%">
        <img src="assets/team/arka-narendra.jpeg" alt="Arka Narendra, Developer" width="185" /><br />
        <b>Arka Narendra</b><br />
        Developer
      </td>
    </tr>
  </table>
</div>
## What it actually does

### Paste, and breathe

Drop a link or paste a message. The hold screen buys you a few seconds while the local analyzer reads the shape of the target instead of guessing at its content.

### See the reason, not just the colour

Every verdict carries its evidence: risky TLD, shortener, raw IP host, punycode, lookalike brand domain, credential lure, redirect parameter, APK path, or double file extension. One glance tells you what tripped the alarm.

### Scan a screenshot with Veylo Lens

Pick a screenshot from your gallery. ML Kit reads the text on-device, then Veylo checks it for urgency, secret-code requests, money pressure, prize lures, APK offers, and secrecy tactics.

### Share straight from another app

```text
WhatsApp · Telegram · Chrome · Files
        Share → Veylo → Hold & Inspect
```

### Know what to do next

Response Center turns the scary part into a checklist: OTP exposure, money already sent, an APK already installed, impersonation, account takeover, and suspicious messages.

<div align="center">
  <img src="assets/mascot/mascot_wave.png" alt="Veylo mascot waving" width="150" />
  <img src="assets/mascot/mascot_safe.png" alt="Veylo mascot celebrating a safe pause" width="150" />
  <img src="assets/mascot/mascot_danger.png" alt="Veylo mascot telling the user to stop" width="150" />
</div>

## Tech stack

| Layer | Technology | Role |
|---|---|---|
| App | Flutter 3.50.1 | Android UI and application runtime |
| Language | Dart 3.14.0 | Application and test code |
| State and DI | GetX 4.7.2 | Reactive state, routing, dependency injection |
| Local storage | shared_preferences 2.5.3 | Consent, settings, history, Shield state |
| OCR | google_mlkit_text_recognition 1.0.3 | On-device text extraction from Lens |
| Image input | image_picker 1.2.4 | Pick screenshots from the Android gallery |
| Android bridge | Kotlin + MethodChannel | Receive Share Sheet text, incoming links, browser handoff, and default-handler status |
| Link handoff | url_launcher 6.3.3 + Android intents | Open an inspected link only after the user chooses the browser action |
| Navigation | Flutter AnimatedSwitcher + custom tokenized bottom bar | Stable shell navigation with a fixed bottom bar; no third-party bottom-navigation package |
| Design system | Custom Dart tokens | Colors, spacing, radii, type, motion, elevation |
| Tests | flutter_test | Analyzer signals, intake channel, and reusable widgets |
| Build | Gradle through Flutter | Debug APK packaging |
| Minimum Android | API 24 | Supported device floor |

There is no backend, no analytics SDK, and no network call in the inspection path.

## Product flow

```text
Paste · Share · Screenshot
            ↓
       Hold & Inspect
            ↓
   Local heuristic analysis
            ↓
  Safe · Caution · Danger
            ↓
  Evidence + response guide
```

## Architecture

```text
lib/
├── app/                 # routes, app shell, GetX wiring
├── core/
│   ├── design/          # colors, spacing, radius, typography, theme
│   ├── presentation/    # semantic verdict styling
│   ├── utils/           # shared formatting helpers
│   └── widgets/         # reusable UI components
├── data/
│   ├── analyzers/       # pure local URL and text heuristics
│   ├── content/         # response guides
│   ├── models/          # scan, evidence, verdict, Shield models
│   └── services/        # storage, history, OCR intake, scanning, Shield
└── features/            # onboarding, home, hold, Lens, result, guides
```

State and dependency injection run on **GetX**. Design values live in `lib/core/design/`, and every reusable component reads those tokens instead of scattering layout numbers across screens.

## Decisions worth explaining

- **Local first.** URL and message heuristics run without shipping inspected text to a server.
- **Explainable by default.** Each non-trivial score is backed by evidence with a title and a human-readable detail.
- **Android-native sharing.** Veylo receives `ACTION_SEND` through a Kotlin `MethodChannel` instead of pretending to intercept every tap in every app.
- **Link checkpoint.** Veylo can be selected as an Android link handler, checks the incoming URL locally, then offers an explicit browser handoff. Android still controls default-handler selection.
- **Foreground Shield.** Clipboard checking stays user-controlled because ordinary Android apps cannot silently read clipboard content in the background.
- **Tokenized UI.** Colours, spacing, radii, typography, motion, and elevation live in dedicated design files, not inline.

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

- `flutter analyze` — no issues found
- `flutter test` — 15 tests passed
- `flutter build apk --debug` — produced `build/app/outputs/flutter-apk/app-debug.apk`

## Branch model

`main` holds releases, `dev` holds integration. Feature work happens on `feat/`, `fix/`, `test/`, `docs/`, `style/`, and `chore/` branches merged into `dev` with `--no-ff`. See [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md).

## Scope and limitations

Veylo reads link and message patterns only. It does not fetch or sandbox remote pages, prove who sent a message, guarantee a verdict, or stop every other Android app from opening a link. Android link interception requires the user to choose Veylo as the link handler; it is not a universal background blocker. Share Sheet intake is user-triggered. Clipboard monitoring is foreground and user-controlled. Veylo is a safety companion, not a universal system blocker.

## License

This project is private and not currently licensed for redistribution.

