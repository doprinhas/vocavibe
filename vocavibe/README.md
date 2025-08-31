# Vocavibe - Voice Chat Assistant

A Flutter-based voice chatbot application designed for iOS and Android, focused on neurological conditions support with Hebrew and English language support.

## 🚀 Current Status: Stage 1 - Login UI (No Backend)

This is the initial implementation with a scalable architecture foundation. The app currently provides:

- **Mock Login System**: Email/phone + OTP login (any credentials work)
- **Persistent Login**: App remembers login state across sessions
- **Navigation**: Login → Conversation → Settings flow
- **Scalable Architecture**: Feature-based organization ready for future stages
- **Localization**: English and Hebrew support with RTL layout
- **Material 3 Design**: Modern UI with theme support

## 🏗️ Architecture

The app is built with a scalable, feature-based architecture:

```
lib/
├── app/                    # App-level configuration
├── core/                   # Shared utilities and services
├── features/               # Feature modules
│   ├── auth/              # Authentication
│   ├── conversation/       # Voice conversation (placeholder)
│   └── settings/          # App settings
├── shared/                 # Reusable components
└── l10n/                  # Localization files
```

### Key Design Decisions

- **State Management**: Provider pattern (easily migratable to Riverpod/Bloc)
- **Navigation**: GoRouter with authentication guards
- **Architecture**: Clean Architecture with Repository pattern
- **Local Storage**: SharedPreferences for login state
- **Testing**: Unit testable architecture from day one

## 🛠️ Development Setup

### Prerequisites

- Flutter SDK (latest stable)
- FVM (Flutter Version Manager) - recommended
- Xcode (for iOS development)
- Android Studio (for Android development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd vocavibe
   ```

2. **Install Flutter dependencies**
   ```bash
   fvm flutter pub get
   ```

3. **Run the app**
   ```bash
   # iOS
   fvm flutter run -d ios
   
   # Android
   fvm flutter run -d android
   ```

## 📱 Features

### Stage 1 (Current)
- ✅ Mock login system
- ✅ Persistent login state
- ✅ Navigation between screens
- ✅ Settings screen with mock data
- ✅ English/Hebrew localization
- ✅ Material 3 design system
- ✅ Scalable architecture foundation

### Upcoming Stages
- **Stage 2**: Local audio recording/playback
- **Stage 3**: Realtime UX skeleton (mocked responses)
- **Stage 4**: HTTP ingestion backend
- **Stage 5**: Gemini Live integration
- **Stage 6**: Real authentication system
- **Stage 7**: Audio conversation features
- **Stage 8**: Settings and personalization
- **Stage 9**: Observability and beta testing

## 🔧 Configuration

### Environment Variables
Currently none required for Stage 1. Future stages will need:
- Gemini Live API keys
- Backend service URLs
- Database connection strings

### Localization
- **English**: Default language
- **Hebrew**: Full RTL support with localized strings

## 🧪 Testing

The architecture is designed for comprehensive testing:

```bash
# Unit tests
fvm flutter test

# Widget tests
fvm flutter test test/widget_test.dart

# Integration tests
fvm flutter test integration_test/
```

## 📁 Project Structure

```
vocavibe/
├── lib/
│   ├── app/               # App configuration
│   │   ├── app.dart       # Main app wrapper
│   │   ├── router.dart    # Navigation configuration
│   │   └── theme.dart     # App theming
│   ├── core/              # Core services
│   │   ├── constants/     # App constants
│   │   ├── services/      # Core services
│   │   └── utils/         # Utility functions
│   ├── features/          # Feature modules
│   │   ├── auth/          # Authentication
│   │   ├── conversation/  # Voice conversation
│   │   └── settings/      # App settings
│   ├── shared/            # Shared components
│   │   ├── widgets/       # Reusable widgets
│   │   └── providers/     # App-level providers
│   └── l10n/              # Localization
├── test/                  # Unit tests
├── integration_test/      # Integration tests
└── README.md             # This file
```

## 🚀 Deployment

### iOS
```bash
fvm flutter build ios
# Open ios/Runner.xcworkspace in Xcode
# Archive and distribute via App Store Connect
```

### Android
```bash
fvm flutter build appbundle
# Upload to Google Play Console
```

## 🤝 Contributing

1. Follow the existing architecture patterns
2. Add tests for new features
3. Update documentation
4. Follow Flutter style guidelines
5. Use conventional commit messages

## 📄 License

[Add your license information here]

## 🆘 Support

For development questions or issues:
- Check the development process document
- Review the stage-specific implementation plans
- Create an issue in the repository

## 🔮 Roadmap

- **Q1 2024**: Complete Stages 1-3 (Basic UI + Audio)
- **Q2 2024**: Complete Stages 4-6 (Backend + Auth)
- **Q3 2024**: Complete Stages 7-8 (Features + Polish)
- **Q4 2024**: Complete Stage 9 (Beta + Launch Prep)

---

**Built with ❤️ using Flutter and following clean architecture principles**
