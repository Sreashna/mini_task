# Mini Tasks App

A Flutter application demonstrating login with OTP, dashboard navigation, REST API integration, local caching with Hive, and state management using GetX.

---

## Features

- **Login Screen** with mobile number validation and OTP (mock) authentication.
- **Dashboard** displaying user info and menu cards.
- **Posts List** fetched from `jsonplaceholder.typicode.com` API.
- **Pull-to-refresh** and **offline support** with cached data using Hive.
- Clean UI following Material Design 3.
- State management and navigation powered by GetX.

---

## Architecture

- MVVM-inspired structure using GetX Controllers as ViewModels.
- Models represent data (e.g., `Post`).
- Views are Flutter widgets/screens.
- Hive for local data persistence.
- HTTP package for API calls.

---

## Getting Started

### Prerequisites

- Flutter SDK installed ([flutter.dev](https://flutter.dev))
- Android Studio / VS Code or preferred IDE
- Device or emulator to run the app

### Installation

1. Clone the repo:

   ```bash
   git clone https://github.com/Sreashna/mini_task.git
   cd mini_task
