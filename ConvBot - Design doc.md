**ConvBot \- VocaVibe \- Design doc**

**Overview:**

* Voice chatbot for iOS and Android that converses with patients (focused: neurological conditions)  
* Saves each audio turn and transcript with metadata.  
* Uses user demographics and past chats to personalise conversations.  
*  Supports both Hebrew and English.

**System Architecture and functionality:**

* Mobile app (iOS/Android) \- Frontend:  
  * Login  
  * Registration \- First time user:  
    * Name  
    * Email/Phone  
    * Sex  
    * DOB  
    * Preferred language  
    * Martial status  
    * Medical condition  
    * Language  
    * Free text  
  * Settings: update personal details, change app language, Latency \- VAD,  log out, etc.  
  * Conversation:  
    Buttons are there as a redundancy; the conversation will be “hands-free”.   
    * Repeat button \- hear again last chatbot’s response.  
    * Close app  
    * Settings button \- navigation to setting   
  * Conversation Flow:   
    * Input: user’s recording \- using VAD to recognize speech finished.  
    * App connects to Gemini Live directly for real-time responses.  
    * After each exchange, the app uploads full recordings and transcripts to the backend.  
    * Output: response recording


  


  


* Backend:  
  * Registration and login  
  * Saves audio recordings to the database:  
    * Metadata \- table.  
    * Recording file \- bucket.  
    * Update conversation’s data table.

    

**User’s Flow:**

* Registration/Login. \- no relogin  
* Get to know the user conversation \- for new users (needs to be characterised).  
* Continuous conversation based on:  
  * User’s demographic information.  
  * Rolling conversation summary.  
  * Last conversation exchanges.

**Database tables:**

* Users \- authentication and users’ information (Registration info \- demographic) and consent fields.  
* Recordings information table (merged with messages; includes user and assistant transcripts).    
* Recordings bucket \- far raw recording files.  
* Conversation’s data \- rolling summary, user profile, and last exchanges.  

	

**Detailed Architecture & Build Plan:**

* High-level goals:
  * Low-latency, hands-free, real-time voice conversations (Hebrew/English).
  * Persist all turns (audio + transcript) with rich metadata for personalization.
  * Privacy-first handling of PHI/PII with auditability and least-privilege access.
  * Mobile-first UX with robust offline/poor-network behavior.

* Proposed stack (suggested; can be adapted to team preferences):
  * Mobile: Flutter (iOS/Android), Dart 3, `flutter_webrtc` (if needed), `flutter_sound` for low-latency capture, `just_audio` for playback, i18n (`flutter_localizations`, `intl`/`easy_localization`), secure storage (`flutter_secure_storage`), push (`firebase_messaging` with APNs on iOS), background audio (`audio_service`/`audio_session`). Use Flutter stable channel (latest) and pin with FVM for reproducible builds.
  * Backend: Python (FastAPI). HTTP APIs; optional WebSocket for notifications only. Background workers with Celery. PostgreSQL for relational data. Object storage (GCS) for audio. Infrastructure on GCP. IaC via Terraform. CI/CD via GitHub Actions.
  * AI/Voice: Gemini Live real-time voice conversation API. Voice Activity Detection (VAD) on-device for end-of-utterance. App calls Gemini Live directly; backend handles persistence and (if required) token mediation.
  * Observability & Security: OpenTelemetry (traces/metrics/logs), Prometheus/Grafana, Sentry. Vault/Secrets Manager. End-to-end TLS. KMS-managed encryption for storage.

---

**System components:**
  * Mobile App (Flutter)
    * Auth: email/phone OTP; device binding; persistent login via refresh tokens with rotation; silent refresh on app start; secure storage of refresh token bound to device.
    * Audio pipeline: on-device VAD, 16kHz mono PCM/Opus capture, jitter buffer, noise suppression, AEC if open-ear playback.
    * Real-time: App connects to Gemini Live directly; backend is not on the media path.
    * Playback: streamed TTS audio from backend as chunks; prebuffer for smoothness.
    * UI: conversation screen with hands-free mode, Repeat, Settings, Exit.
    * Settings: language, latency mode (VAD sensitivity), profile edit, logout.
    * i18n + RTL: Hebrew RTL layouts, number/date/locale formatting.
    * Offline: queue profile updates; prevent start-session when offline; show limited history cached.
  * API Gateway / Backend HTTP
    * Auth endpoints, profile CRUD, settings (user latency preference), conversation lifecycle, recordings listing.
    * Conversation snapshot endpoint on app open; returns summary, user profile, last exchanges.
    * Upload endpoints for finalized recordings and transcripts from the app.
    * JWT verification, rate limiting, request validation.
  * Services
    * User Service: demographics, preferences, consents.
    * Conversation Service: create/close sessions, rolling summary management, last N exchanges, personalization context.
    * Transcript Service: text extraction, diarization attribution (user/bot), language tagging.
    * Personalization Engine: aggregates demographics + history + rolling summary to craft system/context prompts.
    * Notification Service: push for re-engagement, system notices.
  * Storage
    * PostgreSQL: users (with consent fields), conversations, recordings.
    * Object storage: raw audio blobs per turn; derived audio (TTS) if cached; optional waveform thumbnails.
  * Observability
    * Centralized logs, traces; latency (end-to-end), error rates.

---

**App open + conversation flow:**
  1. App launch: if user is logged in, app calls backend to fetch conversation snapshot (summary, user profile, last exchanges, settings incl. latency preference).
  2. App starts conversation and connects to Gemini Live directly; captures full recording.
  3. App uploads each completed exchange (user + response) to backend: audio file(s) + metadata.
  4. Backend stores audio in GCS, computes full transcript (user) per exchange, persists metadata, and updates rolling summary and last exchanges.
  5. App displays updates from its own state; backend can optionally notify on post-processing updates.

---

**API surface (HTTP) — draft:**
  * Auth
    * POST `/auth/register` (email/phone + OTP flow) → `{ accessToken, refreshToken }`
    * POST `/auth/login` → `{ accessToken, refreshToken }`
    * POST `/auth/refresh` → `{ accessToken }`
    * POST `/auth/device/trust` (device info + signed challenge) → `{ deviceId, trusted: true }`
    * POST `/auth/logout` (invalidate refresh token + device binding)
  * Users
    * GET `/users/me`
    * PATCH `/users/me` (name, dob, sex, marital_status, preferred_language, latency_preference, medical_condition, free_text, consent_policy_version, consent_granted_at)
  * Conversations
    * POST `/conversations` (language, device info, latency_preference) → `{ conversationId }`
    * POST `/conversations/{id}/close`
    * GET `/conversations/{id}` (summary, user profile, last exchanges)
    * GET `/conversations` (pagination)
  * Ingestion
    * POST `/conversations/{id}/exchanges` (multipart: audio file(s), metadata) → `{ recordingId }`
    * GET `/recordings/{recordingId}` → signed URL


---

**Database schema (draft):**
  * `users`
    * `id (uuid)`
    * `email (text, unique, nullable if phone)`
    * `phone (text, unique, nullable if email)`
    * `name (text)`
    * `dob (date)`
    * `sex (text)`
    * `marital_status (text)`
    * `preferred_language (text)`
    * `latency_preference (text)`
    * `medical_condition (text)`
    * `free_text (text)`
    * `consent_policy_version (text)`
    * `consent_granted_at (timestamptz)`
    * `trusted_devices (jsonb)`
    * `created_at (timestamptz)`
    * `updated_at (timestamptz)`
  * `auth_credentials` (if not delegating to IdP)
    * `user_id (uuid, fk users)`
    * `password_hash (text)` or external IdP subject
    * `mfa_secret (text, nullable)`
  * `conversations`
    * `id (uuid)`
    * `user_id (uuid)`
    * `started_at (timestamptz)`
    * `ended_at (timestamptz, nullable)`
    * `language (text)`
    * `rolling_summary (text)`
    * `user_profile (jsonb)`
    * `last_exchanges (jsonb)`
  * `recordings`
    * `id (uuid)`
    * `user_id (uuid)`
    * `conversation_id (uuid)`
    * `object_key (text)`
    * `codec (text)`
    * `sample_rate (int)`
    * `size_bytes (bigint)`
    * `duration_ms (int)`
    * `user_transcript (text)`
    * `assistant_transcript (text)`
    * `metadata (jsonb)`
    * `created_at (timestamptz)`

---

**Personalization strategy:**
  * Inputs: demographics, medical condition, preferred language, conversation rolling summary, and last exchanges.
  * Method: Compose a system/context prompt per session that conditions Gemini Live. Include constraints for tone, language, and safety. Update rolling summary after each assistant turn.
  * Safety: Strict filters for medical advice disclaimers; escalation scripts to human clinician (out of scope for v1, design hooks now).

---

**Security, privacy, compliance:**
  * Data minimization: store only necessary PII/PHI; separate auth from profile tables.
  * Encryption: TLS in transit; object storage and DB with KMS; per-tenant or per-environment keys.
  * Secrets: managed via Secrets Manager/Vault; no secrets in code or CI logs.
  * Access control: RBAC for services; signed URLs for recordings; short-lived JWTs.
  * Session persistence: refresh tokens stored in secure enclave/Keychain/Keystore; bound to device (device fingerprint) and rotated; device trust re-validation on suspicious activity (IP/Geo/OS changes).
  * Audit: access logs for recordings and PHI reads; immutable storage for audit stream.
  * Retention: configurable data retention and deletion; data export on request.
  * Region: host in region appropriate for user base and legal requirements.

---

**Latency budget (targets):**
  * Capture + VAD decision: 150–300 ms
  * Uplink to backend: 50–100 ms
  * Backend → Gemini Live round-trip (streaming, partials): first token < 500 ms, full response < 2.5 s
  * Downlink + playback buffer: 50–150 ms
  * End-to-end perceived P95: < 1.0–1.2 s for first audio, < 3 s for full.

---


**Rollout plan (phased):**
  * Phase 0 — Foundations (1–2 weeks)
    * Repos, CI/CD, lint/format, basic infra (DB, object storage), secrets management.
  * Phase 1 — Auth & Profile (1–2 weeks)
    * Registration/login, user profile CRUD, consents, secure storage on device.
  * Phase 2 — Realtime Voice MVP (2–3 weeks)
    * WebSocket session, on-device VAD, stream to backend, proxy to Gemini Live, basic playback.
  * Phase 3 — Persistence & History (1–2 weeks)
    * Recordings to storage, transcripts, recordings listing, conversation summary.
  * Phase 4 — Personalization & Settings (1–2 weeks)
    * System prompt conditioning, language selection, Repeat button, latency/VDA configuration.
  * Phase 5 — Observability & Hardening (1–2 weeks)
    * Metrics, traces, error handling, rate limits, data retention, export/delete.
  * Phase 6 — Beta & Feedback (2–4 weeks)
    * Small cohort rollout, analytics, iteration on latency and UX.

---

**Open questions / decisions:**
  * Confirm Flutter stable channel and audio libraries per device constraints.
  * Exact Gemini Live transport and token mediation details; confirm server-side proxy pattern for persistence.
  * Auth method for initial release (OTP vs OAuth) and compliance needs (HIPAA/GDPR).
  * TTS caching policy and storage costs; codec choice (PCM vs Opus/AAC).
  * Long-term storage retention and anonymization strategy for research.

