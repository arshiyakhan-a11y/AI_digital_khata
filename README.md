# Flutter AI Apps (MVVM + Provider)

All applications follow the same architecture:

```text
lib/
├── core/
├── models/
├── data/
├── viewmodels/
└── views/
```

### Setup

For each application, initialize the Flutter project:

```bash
flutter create .
flutter pub get
```

**Platform permissions**

- Android: Add `RECORD_AUDIO` and `INTERNET` permissions to `AndroidManifest.xml`.
- iOS: Add microphone and speech-recognition usage descriptions to `Info.plist`.

### Application Configuration

| Application   | Database | Configuration           |
| ------------- | -------- | ----------------------- |
| `khata_ai`    | SQLite   | Anthropic API key       |
| `voice_tasks` | SQLite   | Anthropic API key       |
| `ai_store`    | Backend  | Node.js + Anthropic API |

**Khata AI & Voice Tasks**

```bash
flutter run --dart-define=ANTHROPIC_KEY=sk-...
```

**AI Store Backend**

```bash
cd backend
npm install
ANTHROPIC_KEY=sk-... npm start
```

Then run the Flutter application:

```bash
flutter run
```

- Android emulator: `10.0.2.2:3000`
- Physical device: `--dart-define=API=http://<pc-ip>:3000`
- The first registered user automatically becomes the admin.

**Security note:** Khata AI and Voice Tasks currently use API keys inside the application for demonstration purposes. For production, all AI requests should be routed through a secure backend.

### Application Screenshots

#### 1. Splash Screen

\<p align="center">   \<img src="[https://github.com/user-attachments/assets/a31f6222-021b-41fb-8fd2-881c6fc6fac8](https://github.com/user-attachments/assets/a31f6222-021b-41fb-8fd2-881c6fc6fac8)" width="280" alt="Khata AI Splash Screen"/> \</p>

#### 2. Home Screen

\<p align="center">
&#x20; \<img src="[https://github.com/user-attachments/assets/61c64111-1027-4aba-8ca9-877572563764](https://github.com/user-attachments/assets/61c64111-1027-4aba-8ca9-877572563764)" width="280" alt="Khata AI Home Screen"/>
&#x20; \&nbsp;\&nbsp;\&nbsp;
&#x20; \<img src="[https://github.com/user-attachments/assets/6791c298-c5dd-41bd-abe9-7480b05a8506](https://github.com/user-attachments/assets/6791c298-c5dd-41bd-abe9-7480b05a8506)" width="280" alt="Khata AI Empty State"/>
\</p>

#### 3. Khata Voice Entry

\<p align="center">
&#x20; \<img src="[https://github.com/user-attachments/assets/dff8a3b2-125f-448e-8d65-3fbd099ae150](https://github.com/user-attachments/assets/dff8a3b2-125f-448e-8d65-3fbd099ae150)" width="280" alt="Khata Voice Entry"/>
&#x20; \&nbsp;\&nbsp;\&nbsp;
&#x20; \<img src="[https://github.com/user-attachments/assets/f4d0e503-e970-4a97-b6db-108262e439ea](https://github.com/user-attachments/assets/f4d0e503-e970-4a97-b6db-108262e439ea)" width="280" alt="Khata PIN Lock"/>
\</p>

#### 4. Khata Ledger & AI Reminder

\<p align="center">   \<img src="[https://github.com/user-attachments/assets/3b659471-4da9-4d2c-ab28-534589cf5cae](https://github.com/user-attachments/assets/3b659471-4da9-4d2c-ab28-534589cf5cae)" width="280" alt="Khata Ledger and AI Reminder"/> \</p>

#### 5. Khata Reports

\<p align="center">
&#x20; \<img src="[https://github.com/user-attachments/assets/070a977c-4f08-4356-a214-757a0065f5a8](https://github.com/user-attachments/assets/070a977c-4f08-4356-a214-757a0065f5a8)" width="280" alt="Khata Reports"/>
\</p>

#### 6. Munshi AI

\<p align="center">
&#x20; \<img src="[https://github.com/user-attachments/assets/af5805d8-baa6-4310-9c98-dbadebaaa38e](https://github.com/user-attachments/assets/af5805d8-baa6-4310-9c98-dbadebaaa38e)" width="280" alt="Munshi AI"/>
\</p>

#### 7. Khata AI Risk Assessment

\<p align="center">
&#x20; \<img src="[https://github.com/user-attachments/assets/2c77f7b3-f0b9-43df-a28f-843aefeb2b83](https://github.com/user-attachments/assets/2c77f7b3-f0b9-43df-a28f-843aefeb2b83)" width="280" alt="Khata AI Risk Assessment"/>
\</p>

### Application Features

- Animated splash screen
- PIN-based application lock
- Voice-enabled transaction entry
- SQLite-based local storage
- AI-powered reminders
- Ledger management and reports
- Munshi AI assistant
- AI-based financial risk assessment
- Empty-state handling for new accounts

**Native Splash Screen Configuration**

Run the following command once:

```bash
dart run flutter_native_splash:create
```

The native splash screen uses a teal background. The application also includes an informative empty-khata state for new users.
