## Stage 1 — Login UI (no backend) — Implementation Plan

### Objective
Create a simple login experience without a backend. The app shows a login screen on first launch, and after a mock login it navigates to a placeholder conversation screen. On subsequent launches, the app skips login based on a locally stored flag.

**Important**: This stage sets up the foundational app architecture that will support all future stages without major refactoring.

### Prerequisites
- Flutter stable pinned via FVM (see Stage 0).
- Base project created (`vocavibe`).

### Dependencies to add
```bash
# Core dependencies
fvm flutter pub add shared_preferences
fvm flutter pub add provider  # State management
fvm flutter pub add go_router  # Navigation (replaces Navigator 1.0)

# Development dependencies
fvm flutter pub add --dev build_runner
fvm flutter pub add --dev json_annotation
```

### App structure (scalable for all stages)
```
lib/
├── main.dart                    # App entry point, providers setup
├── app/                        # App-level configuration
│   ├── app.dart               # MaterialApp wrapper
│   ├── router.dart            # GoRouter configuration
│   └── theme.dart             # App theme configuration
├── core/                       # Shared utilities
│   ├── constants/             # App constants
│   │   └── app_constants.dart
│   ├── services/              # Core services
│   │   ├── storage_service.dart    # SharedPreferences wrapper
│   │   └── navigation_service.dart # Navigation helper
│   └── utils/                 # Utility functions
│       └── validators.dart    # Form validation
├── features/                   # Feature-based modules
│   ├── auth/                  # Authentication feature
│   │   ├── data/              # Data layer
│   │   │   ├── models/        # Auth models
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/  # Auth repositories
│   │   │       └── auth_repository.dart
│   │   ├── presentation/      # UI layer
│   │   │   ├── screens/       # Auth screens
│   │   │   │   └── login_screen.dart
│   │   │   ├── widgets/       # Auth widgets
│   │   │   │   └── login_form.dart
│   │   │   └── providers/     # Auth state management
│   │   │       └── auth_provider.dart
│   │   └── domain/            # Business logic
│   │       └── usecases/      # Auth use cases
│   │           └── login_usecase.dart
│   ├── conversation/          # Conversation feature (placeholder for now)
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   └── conversation_placeholder_screen.dart
│   │   │   └── providers/
│   │   │       └── conversation_provider.dart
│   │   └── domain/
│   │       └── models/
│   │           └── conversation_model.dart
│   └── settings/              # Settings feature (placeholder for now)
│       ├── presentation/
│       │   ├── screens/
│       │   │   └── settings_screen.dart
│       │   └── providers/
│       │       └── settings_provider.dart
│       └── domain/
│           └── models/
│               └── settings_model.dart
├── shared/                     # Shared components
│   ├── widgets/               # Reusable widgets
│   │   ├── custom_button.dart
│   │   ├── custom_text_field.dart
│   │   └── loading_indicator.dart
│   └── providers/             # App-level providers
│       └── app_provider.dart  # Combines all feature providers
└── l10n/                      # Localization
    ├── intl_en.arb
    └── intl_he.arb
```

### Step-by-step implementation

#### 1. Set up core services and utilities
- Create `StorageService` class wrapping SharedPreferences with typed methods.
- Create `NavigationService` for navigation helpers.
- Set up basic validators for email/phone and OTP.

#### 2. Implement app-level configuration
- Create `AppTheme` with Material 3 configuration.
- Set up `GoRouter` with routes for `/login`, `/conversation`, `/settings`.
- Configure `MaterialApp` with theme, localization, and router.

#### 3. Implement authentication feature
- Create `UserModel` with basic fields (id, email, phone).
- Create `AuthRepository` interface (will be implemented in later stages).
- Create `AuthProvider` managing login state and user data.
- Create `LoginUseCase` for business logic.
- Implement `LoginScreen` and `LoginForm` widgets.

#### 4. Implement conversation placeholder
- Create `ConversationModel` with basic structure.
- Create `ConversationProvider` for state management.
- Implement `ConversationPlaceholderScreen` with logout functionality.

#### 5. Set up state management
- Create `AppProvider` combining all feature providers.
- Wrap app with `MultiProvider` in main.dart.
- Ensure providers are properly scoped and disposed.

#### 6. Add localization
- Add login, conversation, and settings strings to ARB files.
- Ensure proper RTL support for Hebrew.
- Test language switching.

#### 7. Implement navigation flow
- App startup: check login status → route to appropriate screen.
- Login success: navigate to conversation, update storage.
- Logout: clear storage, navigate to login.

#### 8. Add basic error handling and loading states
- Loading indicators during mock operations.
- Basic error boundaries (placeholder for now).
- Form validation feedback.

### Key architectural decisions (future-proof)

#### State Management
- Use `Provider` pattern for simple state management.
- Each feature has its own provider.
- `AppProvider` coordinates between features.
- Easy to migrate to Riverpod/Bloc later if needed.

#### Navigation
- `GoRouter` for declarative routing.
- Route guards for authentication (implemented in later stages).
- Deep linking support ready.

#### Repository Pattern
- Clear separation between data, domain, and presentation layers.
- Easy to swap implementations (mock → real backend).
- Testable architecture.

#### Feature Organization
- Each feature is self-contained with its own models, providers, and UI.
- Shared code in `core/` and `shared/`.
- Easy to add new features without touching existing code.

### Testing considerations
- Unit tests for services and use cases.
- Widget tests for key UI components.
- Integration tests for navigation flow.

### QA checklist
- [ ] First launch shows Login screen
- [ ] Mock login navigates to Conversation placeholder
- [ ] Relaunch skips login (goes to Conversation)
- [ ] Logout returns to Login and clears state
- [ ] Hebrew locale shows RTL and Hebrew strings
- [ ] Navigation works with back button
- [ ] App state persists across app lifecycle

### Versioning & tagging
- Update CHANGELOG: "v0.1.0 — Login UI with scalable architecture (no backend)"
- Tag repo: `v0.1.0`

### Out-of-scope for Stage 1
- Real OTP/network calls
- Backend integration
- Audio capture/playback
- Complex state persistence

### Follow-ups (next stages)
- Stage 2: Add audio recording/playback to conversation feature
- Stage 3: Add realtime UX skeleton with mocked responses
- Stage 4: Replace mock auth with real backend integration
- Stage 5: Add Gemini Live integration to conversation feature

### Migration notes for future stages
- **Stage 2**: Add audio services to `core/services/`, extend conversation models
- **Stage 3**: Add realtime providers and WebSocket services
- **Stage 4**: Implement real `AuthRepository` and add network services
- **Stage 5**: Add Gemini Live service and extend conversation flow
- **Stage 6**: Add database models and persistence services
- **Stage 7**: Extend auth with device trust and secure storage
- **Stage 8**: Add settings persistence and personalization logic
