# Clima 🌦️

A simple and elegant weather application built with Flutter. Clima allows users to quickly check the current weather for any city.

## Features

*   **Current Weather Data:** Get up-to-date weather information including temperature and a visual weather icon based on conditions (e.g., ☀️, ☁️, 🌧️).
*   **City Search:** Easily search for weather conditions in any city around the world using a text input field.
*   **Dynamic UI:** Weather icons and displayed information update based on the fetched data.
*   **(Optional) Current Location Weather:** The `Homepage` screen (if integrated) is set up to fetch weather based on the device's current location.

## Getting Started

This project is a Flutter application.

### Prerequisites

*   Flutter SDK: [Installation Guide](https://docs.flutter.dev/get-started/install)
*   An API key from [OpenWeatherMap](https://openweathermap.org/appid).

### Setup

1.  **Ensure you have the project files.**

2.  **Install dependencies:**
    If you haven't already, run the following command in your project's root directory:
    ```bash
    flutter pub get
    ```

3.  **Configure API Key:**
    The application fetches weather data from OpenWeatherMap. You'll need to use an API key.
    Open the file `lib/screens/screen1.dart`.
    Locate the following line:
    ```dart
    final String apiKey = "65fe3c091769bbd7b4c71aee83b20013";
    ```
    It's recommended to replace `"65fe3c091769bbd7b4c71aee83b20013"` with your personal OpenWeatherMap API key. You can obtain one for free from [OpenWeatherMap](https://openweathermap.org/appid).

4.  **Location Permissions (Android):**
    For features that use the device's location (like the `Homepage` screen):
    Ensure your `android/app/src/main/AndroidManifest.xml` includes the necessary location permissions:
    ```xml
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    ```
    These should already be in place from previous steps.

## Running the Application

1.  **Ensure an emulator is running or a physical device is connected.**
    You can check connected devices with:
    ```bash
    flutter devices
    ```

2.  **Run the app:**
    ```bash
    flutter run
    ```
    This will typically launch `lib/main.dart`, which you can configure to show `Screen1` or `Homepage`.

## Project Structure (Key Files)

*   `lib/main.dart`: Entry point of the application.
*   `lib/screens/screen1.dart`: Main screen displaying weather information via city search.
*   `lib/screens/home.dart`: Alternative screen that attempts to fetch weather based on current device location.
*   `lib/services/location.dart`: Handles fetching device's current GPS location (used by `home.dart`).
*   `pubspec.yaml`: Project dependencies and metadata.

## Dependencies Used

*   **`http`**: For making HTTP requests to the OpenWeatherMap API.
*   **`flutter_spinkit`**: For loading indicators (used in `lib/screens/home.dart`).
*   **`geolocator`**: For fetching device location (used by `lib/services/location.dart`). *Ensure this is listed under `dependencies` (not `dev_dependencies`) in your `pubspec.yaml` for the `Homepage` functionality to work correctly in a release build.*
*   **`cupertino_icons`**: Default Flutter dependency for iOS style icons.

---

This README provides a guide to get started with the Clima app. Feel free to expand it with more details as your project grows!
