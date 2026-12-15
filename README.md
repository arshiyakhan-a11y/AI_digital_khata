# Flutter AI App (MVVM + Provider)
Har app: lib/{core,models,data,viewmodels,views}. Pehle har app folder mein: `flutter create . && flutter pub get`
(Android: AndroidManifest mein RECORD_AUDIO + INTERNET permission, iOS: mic/speech usage strings.)
- khata_ai: SQLite. Run: `flutter run --dart-define=ANTHROPIC_KEY=sk-...`
- voice_tasks: SQLite. Same run command.
- ai_store: backend pehle chalayein: `cd backend && npm i && ANTHROPIC_KEY=sk-... npm start`, phir `flutter run` (emulator: 10.0.2.2:3000, device: --dart-define=API=http://<pc-ip>:3000). Pehla register hone wala user admin hota hai.
Note: Khata/Voice apps mein API key app ke andar hoti hai (sirf demo). Production mein AI calls backend se karwayein.
Animated splash -> PIN lock -> Home. Native splash (teal) ke liye ek baar chalayein: `dart run flutter_native_splash:create`. Khaali khata ka message bhi shamil hai.
<img width="390" height="844" alt="Khata Ledger + AI reminder@1x" src="https://github.com/user-attachments/assets/dfcbc73a-4114-4670-af5e-66ff6a3ce7d4" />
