# Technosoft Task - Flutter User Management App

A modern Flutter application that demonstrates Clean Architecture principles with state management, local persistence, and RESTful API integration.

## 📱 Features

- **User List Display**: Fetch and display users from a remote API in a scrollable list
- **Favorites Management**:
  - Add users to favorites with a single tap
  - Remove users from favorites
  - Favorites persist across app restarts using Hive local storage
- **Dedicated Favorites Screen**: View all favorited users in a separate, easily accessible screen
- **Responsive Design**: Optimized UI for both mobile and tablet devices
- **Clean Architecture**: Well-structured codebase following Clean Architecture principles
- **Modern State Management**: Powered by Riverpod for reactive and efficient state handling

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                      # Core utilities and configurations
│   ├── constants/            # API and app constants
│   └── routes/               # Navigation routing
├── data/                      # Data layer
│   ├── datasources/          # Data sources (remote & local)
│   │   ├── local/           # Hive local storage
│   │   └── remote/          # API integration
│   ├── models/              # Data models with JSON serialization
│   └── repositories/        # Repository implementations
├── domain/                    # Business logic layer
│   └── repositories/        # Repository interfaces
└── presentation/             # UI layer
    ├── providers/           # Riverpod providers
    ├── screens/             # App screens
    └── widgets/             # Reusable widgets
```

### Architecture Layers

1. **Presentation Layer**: UI components, screens, and Riverpod providers
2. **Domain Layer**: Business logic and repository contracts
3. **Data Layer**: Data sources (API, local storage) and repository implementations

## 🛠️ Tech Stack

| Technology     | Purpose                                |
| -------------- | -------------------------------------- |
| **Flutter**    | Cross-platform UI framework            |
| **Riverpod**   | State management solution              |
| **Hive**       | Fast, lightweight local NoSQL database |
| **Dio**        | Powerful HTTP client for API calls     |
| **GoRouter**   | Declarative routing solution           |
| **Material 3** | Modern UI design system                |

## 📦 Dependencies

### Main Dependencies

```yaml
flutter_riverpod: ^2.5.1 # State management
dio: ^5.4.0 # HTTP client
hive: ^2.2.3 # Local storage
hive_flutter: ^1.1.0 # Hive Flutter integration
go_router: ^14.0.0 # Navigation
```

### Dev Dependencies

```yaml
flutter_lints: ^6.0.0 # Code quality
build_runner: ^2.4.5 # Code generation
hive_generator: ^2.0.0 # Hive model generation
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (^3.10.1)
- Dart SDK (^3.10.1)
- Android Studio / VS Code with Flutter extensions
- Git

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd technosoft_task
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**

   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Release

**Android APK:**

```bash
flutter build apk --release
```

**iOS:**

```bash
flutter build ios --release
```

**Web:**

```bash
flutter build web --release
```

## 📖 Key Concepts

### State Management with Riverpod

The app uses Riverpod for efficient state management:

- **Providers**: Located in `lib/presentation/providers/`
- **AsyncNotifier**: Used for managing async operations and state
- **Consumer Widgets**: Used in UI to rebuild on state changes

### Local Persistence with Hive

Favorites are stored locally using Hive:

- **Type-safe**: Uses generated adapters for `UserModel`
- **Fast**: In-memory database with instant access
- **Persistent**: Data survives app restarts
- **Box Name**: `favorites_box` (defined in `HiveConstants`)

### API Integration

The app fetches user data from a mock API:

- **Base URL**: `https://6992e9b58f29113acd3f510a.mockapi.io/api/v1`
- **Endpoint**: `/users`
- **HTTP Client**: Dio with error handling

### Navigation

GoRouter handles navigation between screens:

- **Users Screen** (`/`): Main screen displaying all users
- **Favorites Screen** (`/favorites`): Shows favorited users

## 🎨 UI/UX Features

- **Material 3 Design**: Modern, cohesive design language
- **Responsive Layouts**: Adapts to different screen sizes
- **User Cards**: Clean, card-based user display
- **Favorite Toggle**: Intuitive heart icon for favorites
- **Loading States**: Smooth loading indicators
- **Error Handling**: User-friendly error messages

## 📱 Screens

### 1. Users Screen

- Displays all users fetched from the API
- Shows user avatar, name, and email
- Favorite/unfavorite toggle button
- Pull-to-refresh functionality

### 2. Favorites Screen

- Shows only favorited users
- Persistent storage using Hive
- Same card design for consistency
- Empty state message when no favorites

## 🧪 Testing

Run tests:

```bash
flutter test
```

## 📁 Project Structure

```
technosoft_task/
├── android/              # Android native code
├── ios/                  # iOS native code
├── lib/                  # Main application code
│   ├── core/            # Core utilities
│   ├── data/            # Data layer
│   ├── domain/          # Business logic
│   ├── presentation/    # UI layer
│   └── main.dart        # App entry point
├── test/                # Unit and widget tests
├── web/                 # Web platform code
├── windows/             # Windows native code
├── linux/               # Linux native code
├── macos/               # macOS native code
├── pubspec.yaml         # Dependencies
└── README.md            # This file
```

## 🔧 Configuration

### API Configuration

Edit `lib/core/constants/api_constants.dart` to change API endpoints.

### Theme Configuration

Modify `lib/main.dart` to customize the app theme.

### Hive Box Names

Update `lib/core/constants/hive_constants.dart` for different box names.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 Code Quality

This project follows:

- **Flutter Lints**: Official linting rules
- **Clean Architecture**: Separation of concerns
- **SOLID Principles**: Object-oriented design
- **Consistent Naming**: Clear and descriptive names

## 🐛 Known Issues

None at the moment. Please report issues in the GitHub issue tracker.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

Developed as part of the Technosoft technical assessment.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Riverpod for excellent state management
- Hive for fast local storage
- MockAPI for testing endpoints

---

**Built with ❤️ using Flutter**
