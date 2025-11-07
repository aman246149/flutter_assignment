# Flutter Internship Assignment - Hotspot Host Onboarding

A Flutter application for onboarding potential Hotspot hosts through an interactive questionnaire experience.

## 🎯 Project Overview

This application is designed for individuals applying to become Hotspot hosts on the 8club platform. Hotspot hosts facilitate and manage events at designated locations, fostering community interactions and social engagements. The onboarding questionnaire assesses their suitability and readiness for the role.

## ✨ Features Implemented

### 1. Experience Type Selection Screen
- **Multi-select Experience Cards**: Interactive cards displaying different experience types with background images
- **Grayscale Effect**: Unselected cards display in grayscale, selected cards show full color
- **Auto-scroll Animation**: Selected cards automatically scroll to the first position with smooth animation
- **Character-Limited Text Field**: Multi-line text field with 250 character limit for describing perfect hotspot
- **State Management**: Uses BLoC pattern to manage selected experiences and text input
- **API Integration**: Fetches experiences from the provided API endpoint

### 2. Onboarding Question Screen
- **Multi-line Text Input**: Large text field with 600 character limit for detailed responses
- **Audio Recording**: 
  - Voice recording functionality with waveform visualization
  - Cancel recording option
  - Delete recorded audio capability
- **Video Recording**: 
  - Video picker integration for recording responses
  - Video preview with thumbnail and duration
  - Delete recorded video functionality
- **Dynamic Layout**: Recording buttons disappear when corresponding media is recorded
- **Responsive Design**: Handles keyboard appearance and viewport height changes

## 🏗️ Technical Architecture

### State Management
- **BLoC Pattern**: Implemented using `flutter_bloc` for predictable state management
- **Cubit**: `OnboardingCubit` manages the application state including:
  - Experience fetching and selection
  - Text input management
  - UI state transitions

### API Integration
- **Dio HTTP Client**: Used for API communication
- **Endpoint**: `https://staging.chamberofsecrets.8club.co/v1/experiences?active=true`
- **Error Handling**: Proper error handling for network requests

### UI/UX Features
- **Custom Animations**: 
  - Card selection animations using `flutter_animate`
  - Smooth scrolling to selected cards
  - Button state transitions
- **Responsive Design**: Adapts to different screen sizes and keyboard states
- **Custom Styling**: Consistent theming with custom colors, typography, and spacing

### Media Handling
- **Audio Recording**: Custom voice recorder widget with waveform visualization
- **Video Selection**: Image picker integration for video recording
- **File Management**: Proper file path handling and state management

## 📁 Project Structure

```
lib/
├── bloc/                    # State management (BLoC/Cubit)
│   └── onboarding_cubit.dart
├── constants/               # App constants
│   ├── app_icons.dart      # SVG icon definitions
│   └── app_images.dart     # Image asset definitions
├── models/                  # Data models
│   └── experience.dart     # Experience model
├── repositories/            # Data layer
│   └── onboarding_repository.dart
├── screens/                 # UI screens
│   ├── experience_selection_screen.dart
│   ├── onboarding_question_screen.dart
│   └── widgets/            # Screen-specific widgets
├── services/                # Business logic
│   ├── api_client.dart     # API communication
│   └── video_picker_service.dart
├── theme/                   # App theming
│   ├── app_color.dart      # Color definitions
│   ├── app_theme.dart      # Theme configuration
│   └── app_typography.dart # Text styles
├── utils/                   # Utility functions
│   └── padding_extension.dart
└── widgets/                # Reusable UI components
    ├── background_pattern.dart
    └── next_button.dart
```

## 🚀 Brownie Points Implemented

### UI/UX Enhancements
- ✅ **Pixel-perfect Design**: Carefully implemented spacing, fonts, and colors matching Figma specifications
- ✅ **Responsive Layout**: Handles keyboard appearance and viewport height changes gracefully
- ✅ **Smooth Animations**: Card selection animations and button transitions
- ✅ **Custom Widgets**: Reusable components for consistent UI

### Technical Excellence
- ✅ **Clean Architecture**: Well-organized project structure with separation of concerns
- ✅ **State Management**: Professional BLoC implementation for scalable state handling
- ✅ **API Integration**: Robust HTTP client setup with proper error handling
- ✅ **Code Quality**: Clean, readable code with proper documentation

### Additional Features
- ✅ **Media Playback**: Video preview functionality (brownie point)
- ✅ **Custom Icons**: SVG icon integration for crisp visuals
- ✅ **Accessibility**: Proper widget semantics and keyboard handling

## 🛠️ Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.1
  dio: ^5.5.0
  flutter_bloc: ^9.0.0
  flutter_svg: ^2.2.2
  flutter_animate: ^4.5.2
  image_picker: ^1.2.0
  audio_waveforms: ^1.3.0
  permission_handler: ^12.0.1
  path_provider: ^2.1.5
```

## 🎯 Key Features Summary

| Feature | Status | Notes |
|---------|--------|-------|
| Experience Selection | ✅ | Multi-select with animations |
| Text Input (250 chars) | ✅ | Character limited with counter |
| Question Screen | ✅ | 600 character limit |
| Audio Recording | ✅ | With waveform visualization |
| Video Recording | ✅ | With preview and delete |
| Dynamic Layout | ✅ | Buttons hide when media recorded |
| API Integration | ✅ | Experiences fetched from backend |
| State Management | ✅ | BLoC pattern implemented |
| Animations | ✅ | Smooth transitions and scrolls |
| Responsive Design | ✅ | Keyboard and viewport handling |

## 📱 Demo

The application successfully demonstrates:
- Smooth user experience flow from experience selection to question answering
- Professional media recording capabilities
- Responsive and animated UI
- Robust state management
- Clean, maintainable code architecture

## 🔧 Setup Instructions

1. **Clone the repository**
2. **Install dependencies**: `flutter pub get`
3. **Run the app**: `flutter run`
4. **Build for production**: `flutter build apk` or `flutter build ios`

## 📋 Assignment Requirements Met

All core requirements have been successfully implemented:
- ✅ Experience type selection with multi-select capability
- ✅ Character-limited text fields (250 and 600 characters)
- ✅ Audio and video recording functionality
- ✅ Dynamic layout based on recorded media
- ✅ Clean UI with proper spacing and styling
- ✅ State logging on navigation
- ✅ API integration for experience data

The application demonstrates professional Flutter development practices and delivers a polished, user-friendly onboarding experience for Hotspot hosts.
