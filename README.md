# 🌦️ Weather App (Flutter)

A modern **Weather Application** built using **Flutter** that displays **current weather**, **hourly forecasts**, and **additional weather details** for any city using the **OpenWeatherMap API**.

This project demonstrates real-world Flutter concepts such as API integration, asynchronous programming, state management, and clean UI design using **Material 3 (Dark Theme)**.

---

## 📱 Features

- 🌍 Search weather by city name
- 🔄 Refresh weather data instantly
- 🌡️ Display current temperature
- ☁️ Weather condition icons (Clouds / Sunny / Rain)
- ⏰ Hourly weather forecast (next 5 intervals)
- 💧 Humidity information
- 🌬️ Wind speed details
- 🧭 Atmospheric pressure
- 🌙 Dark mode UI (Material 3)
- 🧩 Reusable widgets for clean architecture

---

## 🛠️ Tech Stack

- **Flutter**
- **Dart**
- **Material Design (Material 3)**
- **HTTP package**
- **OpenWeatherMap API**
- **intl package (Date & Time formatting)**

---

## 📂 Project Structure

```text
lib/
│
├── main.dart             # App entry point & Theme configuration
├── weather_screen.dart   # Main UI & API Logic
├── HourlyForecast.dart   # Reusable widget for forecast items
└── secrets.dart          # API Key storage (Git ignored)

