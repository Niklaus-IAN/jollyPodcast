# Jolly Podcast App

A Flutter application for streaming podcasts with login, podcast listing, and audio playback functionality.

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio
- iOS Simulator / Android Emulator or physical device

### Installation

1. Clone the repository:
```bash
git clone https://github.com/Niklaus-IAN/jollyPodcast.git
cd jollyapp
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Test Credentials

- **Phone Number**: `08114227399`
- **Password**: `Development@101`

## Project Structure

The project follows **MVVM (Model-View-ViewModel)** architecture with **Provider** for state management:

```
lib/
├── data/
│   ├── models/          # Data models (LoginResponse, Podcast, Episode)
│   ├── repositories/    # Repository layer (Auth, Podcast, Episode)
│   └── services/        # API services (ApiService, AuthService, etc.)
├── viewmodels/          # ViewModels for state management
├── views/               # UI Screens (Login, PodcastList, Episodes, Player)
├── widgets/             # Reusable widgets (PodcastCard, EpisodeTile)
└── utils/               # Constants and exceptions
```

## Architecture

### MVVM Pattern

- **Model**: Data models representing API responses
- **View**: UI screens and widgets
- **ViewModel**: Business logic and state management using Provider

### State Management

**Provider** is used for state management:
- `LoginViewModel`: Authentication
- `PodcastListViewModel`: Podcast list
- `EpisodeViewModel`: Episode list
- `PlayerViewModel`: Audio playback with background support
- `NewestEpisodesViewModel`: Newest episodes
- `ConnectivityViewModel`: Network monitoring

## API Endpoints

### 1. Login
- **Endpoint**: `POST https://api.jollypodcast.net/api/auth/login`
- **Method**: POST
- **Body**: Form-data
  - `phone_number`: 08114227399
  - `password`: Development@101
- **Response**: Returns token in `data.token`

### 2. Get Podcasts
- **Endpoint**: `GET https://api.jollypodcast.net/api/podcasts/top-jolly?page=1&per_page=20`
- **Method**: GET
- **Headers**: `Authorization: Bearer {token}`
- **Response**: List of podcasts

### 3. Get Episodes
- **Endpoint**: `GET https://api.jollypodcast.net/api/podcasts/{podcastId}/episodes?page=1&per_page=10`
- **Method**: GET
- **Headers**: `Authorization: Bearer {token}`
- **Response**: List of episodes for the podcast

### 4. Get All Episodes
- **Endpoint**: `GET https://api.jollypodcast.net/api/episodes?page=1&per_page=20`
- **Method**: GET
- **Headers**: `Authorization: Bearer {token}`
- **Response**: List of all episodes (newest first)

## Packages Used

- **dio**: ^5.4.0 - HTTP client
- **provider**: ^6.1.1 - State management
- **shared_preferences**: ^2.2.2 - Local storage
- **just_audio**: ^0.9.36 - Audio playback
- **audio_service**: ^0.18.10 - Background audio
- **cached_network_image**: ^3.3.1 - Image caching
- **flutter_svg**: ^2.0.9 - SVG support
- **shimmer**: ^3.0.0 - Loading effects
- **connectivity_plus**: ^5.0.2 - Network monitoring
- **permission_handler**: ^11.3.1 - Permissions

## Features

✅ User authentication  
✅ Podcast & episode browsing  
✅ Audio playback with controls  
✅ Background audio playback  
✅ Notification & lock screen controls  
✅ Shimmer loading effects  
✅ Connectivity monitoring  
✅ Modern UI with Nunito font

## Assumptions

1. The API returns podcasts in a nested structure (`data.data.data`)
2. Episodes have a `content_url` field for audio playback
3. Images may be optional (handled with placeholder widgets)
4. At least 2 episodes per podcast are available for testing playback
5. Phone numbers are converted from international format (+234) to local format (0...) for API

## Screens

- Splash Screen
- Login Screen
- Newest Episodes (Discover)
- Podcast List (Categories)
- Episodes Detail
- Player Screen
- Library (placeholder)

## Android Setup

- NDK version: 27.0.12077973 (configured)
- MainActivity extends AudioServiceActivity
- Permissions: INTERNET, WAKE_LOCK, FOREGROUND_SERVICE, POST_NOTIFICATIONS

## License

This project is part of a coding assessment.
