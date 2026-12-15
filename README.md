# Khata AI

A digital khata (credit ledger) you can talk to. Add entries by voice, send a polite repayment reminder in one tap, and check whether a customer is safe to lend to. Your data stays on your device.

## Screens

| Splash | Home | Empty state |
|:--:|:--:|:--:|
| <img src="https://github.com/user-attachments/assets/a31f6222-021b-41fb-8fd2-881c6fc6fac8" width="240" alt="Khata AI splash screen"> | <img src="https://github.com/user-attachments/assets/61c64111-1027-4aba-8ca9-877572563764" width="240" alt="Khata AI home screen"> | <img src="https://github.com/user-attachments/assets/6791c298-c5dd-41bd-abe9-7480b05a8506" width="240" alt="Khata AI empty state"> |
| **Voice entry** | **PIN lock** | **Ledger and AI reminder** |
| <img src="https://github.com/user-attachments/assets/dff8a3b2-125f-448e-8d65-3fbd099ae150" width="240" alt="Voice entry"> | <img src="https://github.com/user-attachments/assets/f4d0e503-e970-4a97-b6db-108262e439ea" width="240" alt="PIN lock"> | <img src="https://github.com/user-attachments/assets/3b659471-4da9-4d2c-ab28-534589cf5cae" width="240" alt="Customer ledger and AI reminder"> |
| **Reports** | **Munshi AI** | **Risk assessment** |
| <img src="https://github.com/user-attachments/assets/070a977c-4f08-4356-a214-757a0065f5a8" width="240" alt="Reports"> | <img src="https://github.com/user-attachments/assets/af5805d8-baa6-4310-9c98-dbadebaaa38e" width="240" alt="Munshi AI"> | <img src="https://github.com/user-attachments/assets/2c77f7b3-f0b9-43df-a28f-843aefeb2b83" width="240" alt="AI risk assessment"> |

## Features

| Area | What you get |
|---|---|
| **Security** | PIN lock on launch, animated splash, then straight to your khata |
| **Entry** | Voice transaction entry, plus manual entry when you prefer typing |
| **Customers** | Per-customer ledger, WhatsApp number for direct chat, repayment date with an Overdue badge |
| **AI reminders** | A polite Roman Urdu WhatsApp message, written for you and ready to send |
| **AI risk check** | A suggested credit limit before you lend more |
| **Munshi AI** | Ask your khata questions in plain language |
| **Reports** | Charts and an AI-written summary |
| **First run** | A helpful empty-khata state for new accounts |
| **Storage** | Local SQLite, and old databases upgrade automatically |

## Architecture

MVVM with Provider.

```text
lib/
├── core/         theme, AI service, shared widgets
├── models/       data classes
├── data/         SQLite access
├── viewmodels/   state and AI calls
└── views/        screens
```

## Getting started

**1. Initialize the project**

```bash
flutter create .
flutter pub get
```

**2. Add platform permissions**

| Platform | Required |
|---|---|
| Android | `RECORD_AUDIO` and `INTERNET` in `AndroidManifest.xml` |
| iOS | Microphone and speech-recognition usage descriptions in `Info.plist` |

**3. Generate the native splash screen (once)**

```bash
dart run flutter_native_splash:create
```

**4. Run**

```bash
flutter run --dart-define=ANTHROPIC_KEY=sk-...
```

> **Security note:** the API key is kept inside the app, which is acceptable for a demo only. For production, route all AI requests through a secure backend.
