# Live Tracking App

A premium Flutter application demonstrating real-time courier tracking with smooth marker animations, custom map styling, and a clean architecture approach.

## 🚀 Key Features

- **Smooth Marker Animation**: Fluid movement and rotation interpolation for the courier marker (no jumping).
- **Live Tracking Simulation**: WebSocket-like stream simulation for realistic movement updates.
- **Custom Map Styling**: Advanced Light and Dark mode styling for Google Maps.
- **Premium UI**: Reusable, responsive bottom info card with delivery timeline and status indicators.
- **Camera Follow Rider**: Intelligent camera management that keeps the rider in focus.
- **Clean Architecture**: Strict separation of concerns (Core, Data, Domain, Presentation).
- **Riverpod State Management**: High-performance state handling with granular rebuild optimizations.
- **Switchable Vehicle Markers**: Seamlessly switch between **Bike**, **Motorcycle**, and **Car** markers by clicking the vehicle name label in the info card.

## 🏗️ Architecture

The project follows **Clean Architecture** principles to ensure maintainability and testability:

- **Core**: Contains app-level constants, themes, and shared services (Map styles, Location providers).
- **Data**: Implements data sources and repositories (Mock tracking data).
- **Domain**: Contains business logic entities and use cases (ETA calculation, Tracking use cases).
- **Presentation**: UI layer using **Riverpod** StateNotifiers to manage state and logic, keeping widgets purely declarative.

## 🛠️ Setup Instructions

### Prerequisites
- Flutter SDK (v3.35.7) or later recommended
- Android Studio / VS Code
- Google Maps API Key (configured in AndroidManifest.xml and AppDelegate.swift)

### Installation
1. Clone the repository:
   ```bash
   git clone [repository-url]
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Generate state classes (Freezed):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. Run the app:
   ```bash
   flutter run
   ```


Repo Link
https://github.com/kest-cloud/live_tracking_app

App link
https://drive.google.com/file/d/1xTTMmbKOdMJSW125vqTXmYaRNpwdxy-p/view?usp=sharing



---
Developed with ❤️ focus on performance and quality.
