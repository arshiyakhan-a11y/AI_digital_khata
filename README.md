# Flutter AI App (MVVM + Provider)
Har app: lib/{core,models,data,viewmodels,views}. Pehle har app folder mein: `flutter create . && flutter pub get`
(Android: AndroidManifest mein RECORD_AUDIO + INTERNET permission, iOS: mic/speech usage strings.)
- khata_ai: SQLite. Run: `flutter run --dart-define=ANTHROPIC_KEY=sk-...`
- voice_tasks: SQLite. Same run command.
- ai_store: backend pehle chalayein: `cd backend && npm i && ANTHROPIC_KEY=sk-... npm start`, phir `flutter run` (emulator: 10.0.2.2:3000, device: --dart-define=API=http://<pc-ip>:3000). Pehla register hone wala user admin hota hai.
Note: Khata/Voice apps mein API key app ke andar hoti hai (sirf demo). Production mein AI calls backend se karwayein.
Animated splash -> PIN lock -> Home. Native splash (teal) ke liye ek baar chalayein: `dart run flutter_native_splash:create`. Khaali khata ka message bhi shamil hai.
Splash Screen
<img width="780" height="1688" alt="Khata v5 Splash@2x" src="https://github.com/user-attachments/assets/a31f6222-021b-41fb-8fd2-881c6fc6fac8" />
Home Screen
<img width="780" height="1688" alt="Khata v4 Home@2x" src="https://github.com/user-attachments/assets/61c64111-1027-4aba-8ca9-877572563764" />
<img width="780" height="1688" alt="Khata v5 Empty state@2x" src="https://github.com/user-attachments/assets/6791c298-c5dd-41bd-abe9-7480b05a8506" />
Khata Voice Entry
<img width="780" height="1688" alt="Khata Voice entry@2x" src="https://github.com/user-attachments/assets/dff8a3b2-125f-448e-8d65-3fbd099ae150" />
<img width="780" height="1688" alt="Khata PIN lock@2x" src="https://github.com/user-attachments/assets/f4d0e503-e970-4a97-b6db-108262e439ea" />
Khata Ledger Plus Ai Reminder
<img width="780" height="1688" alt="Khata Ledger + AI reminder@2x" src="https://github.com/user-attachments/assets/3b659471-4da9-4d2c-ab28-534589cf5cae" />
Khata Reports
<img width="780" height="1688" alt="Khata Reports@2x" src="https://github.com/user-attachments/assets/070a977c-4f08-4356-a214-757a0065f5a8" />
Munshi Ai
<img width="780" height="1688" alt="Khata v4 Munshi AI@2x" src="https://github.com/user-attachments/assets/af5805d8-baa6-4310-9c98-dbadebaaa38e" />
Khata Ai Risk
<img width="780" height="1688" alt="Khata v4 AI Risk@2x" src="https://github.com/user-attachments/assets/2c77f7b3-f0b9-43df-a28f-843aefeb2b83" />






