# Flutter Dark Theme Weather App ⛅️

A sleek, responsive, and fully dark-themed weather application built with Flutter. This project fetches real-time weather data from [WeatherAPI.com](https://www.weatherapi.com/) and provides an elegant interface for users to check the weather anywhere in the world.

## Features ✨

- **Strict Dark Theme**: A beautifully designed UI utilizing deep grays, blacks, and high-contrast text for a premium feel.
- **City Search**: Easily search for real-time weather data in any city around the globe.
- **GPS Integration**: Tap the "My Location" button to automatically request permissions and fetch weather data based on your device's current coordinates.
- **Live Weather Details**: Displays current temperature, weather condition text, dynamic weather icons, humidity, and wind speed.
- **Clean Architecture**: Follows a clean UI/Widget separation model (`lib/pages`, `lib/widgets`, and `lib/services`).

## Screenshots 📱

<p align="center">
  <img src="assets/screenshots/screenshot1.png" width="30%" alt="Home Screen"/>
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshots/screenshot2.png" width="30%" alt="Search Results"/>
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshots/screenshot3.png" width="30%" alt="Location Permission"/>
</p>

## Tech Stack & Packages 🛠️

- **Framework:** Flutter / Dart
- **Networking:** [`http`](https://pub.dev/packages/http)
- **Environment Management:** [`flutter_dotenv`](https://pub.dev/packages/flutter_dotenv) (Securing API Keys)
- **Location Services:** [`geolocator`](https://pub.dev/packages/geolocator) & [`permission_handler`](https://pub.dev/packages/permission_handler)

## Getting Started 🚀

### 1. Clone the repository
```bash
git clone <repository-url>
cd weatherapp
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Setup your API Key
This app requires an API key from [WeatherAPI.com](https://www.weatherapi.com/). 
Create a file named `.env` in the root directory of the project and add your API key:
```env
WEATHER_API_KEY=your_api_key_here
```

### 4. Run the App
Ensure you have an emulator running or a physical device connected.
```bash
flutter run
```

> **Note for Android:** Ensure that your device has Location services enabled if you wish to use the "My Location" feature. The app handles permission requests automatically!

## Directory Structure 📁

```text
lib/
 ├── main.dart                      # App entry point & Theme setup
 ├── pages/
 │    └── weather_home_page.dart    # Main stateful screen managing data fetches
 ├── services/
 │    └── weather_service.dart      # HTTP logic and API integration
 └── widgets/
      ├── search_bar_widget.dart    # Reusable search input and action buttons
      ├── weather_info_display.dart # Reusable UI for displaying weather data
      └── weather_detail_item.dart  # Reusable sub-component for humidity/wind
```
