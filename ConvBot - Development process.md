**ConvBot - VocaVibe - Development Process**

**Goal:** Ship working increments quickly to real devices. Stage 1 is intentionally basic so you can see and interact with an app on phones immediately.

---

**Stage 0 - Prerequisites & Environment (0.5-1 day)**

* Install tooling (macOS):
  * Xcode (for iOS), Android Studio (for Android SDKs/Emulators)
  * Homebrew: `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`
  * FVM (Flutter Version Manager): `brew install fvm`
* Flutter (latest stable, pinned):
  * `fvm install stable`
  * `fvm use stable`
  * `fvm flutter doctor`
  * `fvm install stable --force` (ensure newest stable is installed)
  * `fvm flutter --version` (verify exact Flutter version)
* Create project:
  * `fvm flutter create vocavibe`
  * `cd vocavibe`
* Add core packages (initial minimal set):
  * `flutter_sound` (recording), `just_audio` (playback)
  * `permission_handler` (microphone), `intl` (i18n), `flutter_localizations`
  * Later stages: `flutter_secure_storage`, `http` or `dio` (uploads), `flutter_webrtc` (if needed)

Deliverable:
* You can run `fvm flutter run -d ios` or `fvm flutter run -d android` and see the default Flutter counter app on your device or simulator.

---

**Stage 1 - Login UI (no backend) (0.5-1 day)**

Scope:
* Very basic login screen with email/phone input and OTP code fields (mocked).
* "Login" button simulates success and stores a local flag to skip login next launch.
* Navigate to a placeholder conversation screen after mock login.

Key steps:
* Build login form (Flutter form validation, input fields, submit button).
* Mock OTP flow: hardcode success after tapping Login.
* Persist "isLoggedIn" boolean locally (e.g., `SharedPreferences`) to auto-skip login.

Acceptance criteria:
* App launches to login screen on first run; after mock login it navigates to placeholder conversation UI.
* On relaunch, app skips login and lands on the placeholder conversation screen.

Deliverable:
* Tagged build `v0.1.0` with a simple login experience, no backend.

---

**Stage 2 - Hello Voice on Device (no backend) (1-2 days)**

Scope:
* Single screen placeholder for conversation with:
  * Start Recording, Stop, Play Last Recording, Repeat buttons
  * Language toggle (English/Hebrew) to verify RTL and localization basics
* Recording saved locally (temporary app directory). Playback from local file.
* Request microphone permission on first run.

Key steps:
* Configure iOS `Info.plist` and Android `AndroidManifest.xml` with microphone permissions.
* Implement recording via `flutter_sound` in PCM/AAC with `16kHz` mono preferred.
* Implement playback via `just_audio`.
* Add simple i18n using `flutter_localizations` and `intl` (two ARB files: `en`, `he`).

Acceptance criteria:
* App installs and launches on both iOS and Android.
* You can record a short clip and play it back.
* Hebrew UI flips to RTL and strings appear correctly.
* Repeat replays the last assistant output (for now, same as last recording or a static asset).

Deliverable:
* Tagged build `v0.2.0` you can demo on phones.

---

**Stage 3 - Realtime UX Skeleton (client-only mock) (1-2 days)**

Scope:
* Simulate realtime conversation without a backend:
  * After recording stops, show a fake “transcribing…” status then a mock assistant response.
  * Stream mock assistant audio using a local asset in small chunks to simulate low-latency playback.
* Keep the same UI; add a minimal conversation history list (local in memory).

Acceptance criteria:
* The UI shows a believable end-of-utterance → response flow.
* Repeat button replays the last assistant audio asset.

Deliverable:
* Tagged build `v0.3.0` with a realistic conversation feel on device, still offline.

---

**Stage 4 - Backend Skeleton (HTTP ingestion) (2-3 days)**

Scope:
* Minimal backend with HTTP endpoints to accept uploads of completed exchanges:
  * `POST /conversations/{id}/exchanges` (multipart: audio file(s), metadata)
* No auth. Persist to local disk or memory only.
* Client records locally and uploads completed exchanges via HTTP.

Acceptance criteria:
* Recording is uploaded; backend responds with `{ recordingId }`.
* Client can fetch a signed URL and replay uploaded audio.

Deliverable:
* Tagged build `v0.4.0` with ingestion working.

---

**Stage 5 - Real Service Integration (App → Gemini Live) (3-5 days)**

Scope:
* App connects to Gemini Live directly for realtime responses.
* Backend issues short-lived tokens if needed and ingests completed exchanges.

Acceptance criteria:
* First audio from assistant < ~1.2s on a good network; playback works.

Deliverable:
* Tagged build `v0.5.0` with real AI responses.

---

**Stage 6 - Persistence MVP (2-3 days)**

Scope:
* Introduce PostgreSQL and GCS. Implement simplified schema:
  * `users` (with consent fields later)
  * `conversations` (includes `rolling_summary`, `user_profile`, `last_exchanges`)
  * `recordings` (audio object, `user_transcript`, `assistant_transcript`, `metadata`)
* On each exchange, persist the recording and update conversation summary.

Acceptance criteria:
* Recordings stored; transcripts saved (server-side for user), conversation summary updates.
* Client can fetch a signed URL for a recording.

Deliverable:
* Tagged build `v0.6.0` with persistence.

---

**Stage 7 - Auth + Persistent Login with Device Trust (3-5 days)**

Scope:
* Email/phone login (OTP only).
* Persistent login: refresh tokens stored in secure storage, device-bound; silent refresh on app start.
* Add `POST /auth/device/trust`, `POST /auth/logout`; `users.trusted_devices (jsonb)`.

Acceptance criteria:
* After first login, reopening the app goes directly to conversation screen without re-login.
* Logout clears tokens and device binding.

Deliverable:
* Tagged build `v0.7.0` with persistent login.

---

**Stage 8 - Settings, Personalization, and Repeat Polish (2-4 days)**

Scope:
* Settings screen: change language, VAD sensitivity (latency), profile edit fields.
* Personalization: include demographics and rolling summary in session context.
* Repeat button replays last assistant response from cached stream or by fetching with `recordingId`.

Acceptance criteria:
* Settings persist and affect the next session.
* Assistant tone/language follows preferences.

Deliverable:
* Tagged build `v0.8.0` with personalization.

---

**Stage 9 - Observability, Hardening, and Beta (1-2 weeks)**

Scope:
* Add metrics, traces, and logs; basic WAF; data retention policy paths.
* Error handling, retries, offline messaging; UX polish.
* Small beta cohort, feedback loop, performance tuning.

Deliverable:
* Tagged build `v0.9.0` (beta). Plan for `v1.0.0` based on feedback.

---

**Appendix A - Flutter app scaffolding snippets**

pubspec (excerpt):
```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  intl: ^0.19.0
  permission_handler: ^11.3.0
  flutter_sound: ^9.2.13
  just_audio: ^0.9.36

dev_dependencies:
  flutter_lints: ^4.0.0
```

Permission setup:
```xml
<!-- iOS: ios/Runner/Info.plist -->
<key>NSMicrophoneUsageDescription</key>
<string>We need microphone access to record your voice.</string>
```

```xml
<!-- Android: android/app/src/main/AndroidManifest.xml -->
<uses-permission android:name="android.permission.RECORD_AUDIO" />
```

Minimal record/play flow (pseudo):
```dart
final recorder = FlutterSoundRecorder();
final player = AudioPlayer();

Future<void> startRecording() async {
  await Permission.microphone.request();
  await recorder.openRecorder();
  await recorder.startRecorder(toFile: 'last.aac');
}

Future<void> stopRecording() async {
  final path = await recorder.stopRecorder();
  await recorder.closeRecorder();
  // Save path for playback
}

Future<void> playLast() async {
  await player.setFilePath('last.aac');
  await player.play();
}
```

---

**Appendix B - Tips for a smooth Stage 1**

* Use a physical device for iOS audio testing (simulator is limited for mic).
* Start with English UI; add Hebrew after basic flow works.
* Commit early and tag each stage; avoid large untagged changes.
* Keep logs simple (print statements) in Stage 1; add proper logging later.


