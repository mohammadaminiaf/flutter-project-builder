# Flutter Builder CLI

A powerful command-line tool that automates the creation of Flutter projects with a modern, well-organized architecture including dependency injection, state management, routing, and theming.

## 🚀 Features

- **Modern Architecture**: Creates projects with clean architecture patterns
- **Dependency Injection**: Pre-configured GetIt setup
- **State Management**: Flutter Bloc with example auth cubit
- **Routing**: GoRouter with basic route setup
- **Theming**: Material 3 theme configuration
- **Project Structure**: Organized folder structure for scalable apps
- **Auto Dependencies**: Automatically adds required packages

## 📋 Prerequisites

Before using Flutter Builder, ensure you have:

- **Dart SDK** (version 3.9.2 or higher)
- **Flutter SDK** installed and added to your PATH
- Basic knowledge of command-line interfaces

## 🛠️ Installation

### Option 1: Install from Source (Recommended)

1. Clone this repository:
```bash
git clone https://github.com/mohammadaminiaf/flutter_builder.git
cd flutter_builder
```

2. Install dependencies:
```bash
dart pub get
```

3. Make the tool globally available:
```bash
dart pub global activate --source path .
```

### Option 2: Install from Pub (when published)

```bash
dart pub global activate flutter_builder
```

## 🎯 Usage

### Basic Usage

Create a new Flutter project with modern architecture:

```bash
flutter_builder my_awesome_app
```

This single command will:
1. ✅ Create a new Flutter project named `my_awesome_app`
2. 📁 Set up organized folder structure
3. 📄 Generate template files with working code
4. 🎨 Configure Material 3 theming
5. 🔧 Set up dependency injection with GetIt
6. 📱 Add Flutter Bloc state management
7. 🛣️ Configure GoRouter for navigation
8. 📦 Install required dependencies

### What Gets Created

#### 1. Project Structure
```
my_awesome_app/
├── lib/
│   ├── main.dart                    # App entry point with DI setup
│   ├── locator.dart                 # GetIt dependency injection
│   ├── bloc_providers.dart          # MultiBlocProvider setup
│   ├── app/
│   │   ├── themes/
│   │   │   └── app_theme.dart       # Material 3 theme
│   │   └── routes/
│   │       └── app_router.dart      # GoRouter configuration
│   ├── features/
│   │   └── auth/
│   │       ├── adapters/
│   │       │   └── auth_adapter.dart
│   │       ├── repositories/
│   │       │   └── auth_repository.dart
│   │       ├── cubits/
│   │       │   └── auth_cubit.dart
│   │       └── screens/
│   │           └── home_screen.dart
│   └── core/
│       ├── constants/
│       │   ├── endpoints.dart
│       │   └── database_keys.dart
│       └── database/
│           └── secure_storage_helper.dart
└── assets/
    ├── images/
    ├── icons/
    └── fonts/
```

#### 2. Pre-configured Features

**🔐 Authentication Example**
- Complete auth flow with sign in/out
- Mock adapter for testing
- Repository pattern implementation
- Bloc state management

**🎨 Theming**
- Material 3 design system
- Custom color scheme
- Outlined icons (iOS-like)

**🛣️ Navigation**
- GoRouter setup
- Home route configured
- Ready for additional routes

**💉 Dependency Injection**
- GetIt service locator
- Pre-registered services
- Easy to extend

## 🏃‍♂️ Getting Started

After creating your project:

1. **Navigate to your project:**
```bash
cd my_awesome_app
```

2. **Run the app:**
```bash
flutter run
```

3. **Start developing:**
   - The app comes with a working authentication example
   - Sign in/out buttons demonstrate the state management
   - All dependencies are already installed

## 🔧 Customization

### Adding New Features

1. **Create new feature folder:**
```bash
mkdir lib/features/my_feature
mkdir lib/features/my_feature/{adapters,repositories,cubits,screens,models}
```

2. **Add to locator.dart:**
```dart
locator.registerLazySingleton<MyFeatureRepository>(() => MyFeatureRepository());
```

3. **Add to bloc_providers.dart:**
```dart
BlocProvider<MyFeatureCubit>(
  create: (_) => MyFeatureCubit(locator<MyFeatureRepository>()),
),
```

### Adding New Routes

Update `lib/app/routes/app_router.dart`:

```dart
GoRoute(
  path: '/my-feature',
  name: 'my-feature',
  builder: (context, state) => const MyFeatureScreen(),
),
```

### Customizing Theme

Modify `lib/app/themes/app_theme.dart`:

```dart
static ThemeData get light {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), // Change color
    // Add more customizations
  );
}
```

## 📦 Included Dependencies

The tool automatically adds these packages:

- `flutter_bloc` - State management
- `get_it` - Dependency injection
- `go_router` - Declarative routing

## 🏗️ Architecture Overview

The generated projects follow these principles:

- **Clean Architecture**: Separation of concerns with adapters, repositories, and cubits
- **Dependency Injection**: Loose coupling with GetIt service locator
- **State Management**: Predictable state changes with Flutter Bloc
- **Feature-based Structure**: Organized by features, not file types
- **Material 3**: Modern design system with outlined icons

## 🐛 Troubleshooting

### Common Issues

#### Flutter Not Found
```
❌ Flutter create failed: 'flutter' is not recognized
```

**Solution**: Ensure Flutter is installed and added to your PATH.

#### Permission Errors
```
❌ Permission denied
```

**Solution**: Run with appropriate permissions or check folder write access.

#### Project Already Exists
```
❌ Folder "my_app" already exists. Choose another name.
```

**Solution**: Choose a different project name or delete the existing folder.

#### Dependencies Not Added
```
⚠️ Failed to auto-add dependencies
```

**Solution**: Run manually in your project directory:
```bash
flutter pub add flutter_bloc get_it go_router
```

### Debug Mode

Run with verbose output:
```bash
dart run bin/flutter_builder.dart my_app
```

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/amazing-feature`
3. **Commit** your changes: `git commit -m 'Add amazing feature'`
4. **Push** to the branch: `git push origin feature/amazing-feature`
5. **Open** a Pull Request

### Ideas for Contributions

- [ ] Add project templates (web, desktop, mobile)
- [ ] Support for different state management (Provider, Riverpod)
- [ ] Integration with popular packages (Firebase, Supabase)
- [ ] Custom theme generation
- [ ] CI/CD pipeline templates
- [ ] Additional feature templates (user profile, settings, etc.)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Built with [Dart](https://dart.dev/) and [Flutter](https://flutter.dev/)
- Inspired by the need for faster Flutter project setup
- Community feedback and contributions

## 📞 Support

For questions, issues, or feature requests:

- 📧 Open an issue on [GitHub](https://github.com/mohammadaminiaf/flutter_builder/issues)
- 💬 Join our discussions
- 📖 Check the documentation

---

**Happy Flutter Development! 🎉**

*Start building amazing Flutter apps in seconds, not minutes.*