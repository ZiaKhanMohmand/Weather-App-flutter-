# 🌤️ Weather App — Flutter

A beautiful, real-time weather app built with Flutter that delivers live weather data with a dynamic, condition-aware UI. Designed end-to-end in Figma before Flutter implementation.

---

## ✨ Features

- 🔍 **City Search** — Search weather for any city worldwide
- 🌡️ **Live Temperature** — Real-time temperature in Celsius
- 🎨 **Dynamic UI** — Background gradient changes based on weather condition (sunny, rainy, cloudy)
- 💧 **Humidity & Wind** — Displays humidity percentage and wind speed
- 🌅 **Sunrise & Sunset** — Accurate local sunrise/sunset times with timezone support
- 🎬 **Lottie Animations** — Beautiful weather animations (rain, sunny, cloudy)
- ⚡ **Fast & Lightweight** — Minimal dependencies, smooth performance

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter / Dart |
| API | [OpenWeatherMap API](https://openweathermap.org/api) |
| Animations | Lottie |
| Date Formatting | intl |
| Architecture | Service-based (WeatherService + Model) |
| Design Tool | Figma |

---

## 📂 Project Structure

```
lib/
├── main.dart                   # App entry point
├── models/
│   └── weather_model.dart      # Weather data model
├── screens/
│   └── home_screen.dart        # Main UI screen
├── services/
│   └── weather_services.dart   # API service layer
└── widgets/
    └── weather_card.dart       # Reusable weather card widget

assets/
├── rain.json                   # Lottie rain animation
├── sunny.json                  # Lottie sunny animation
└── cloudy.json                 # Lottie cloudy animation
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- An API key from [OpenWeatherMap](https://openweathermap.org/api) (free tier works)

### Installation

**1. Clone the repository**
```bash
git clone https://github.com/ZiaKhanMohmand/weather-app-flutter.git
cd weather-app-flutter
```

**2. Install dependencies**
```bash
flutter pub get
```

**3. Add your API key**

Open `lib/services/weather_services.dart` and replace the placeholder:
```dart
const String apiKey = 'YOUR_API_KEY_HERE';
```

**4. Run the app**
```bash
flutter run
```

---

## 🌐 API Reference

This app uses the **OpenWeatherMap Current Weather API**:

```
GET https://api.openweathermap.org/data/2.5/weather?q={city}&appid={API_KEY}&units=metric
```

**Response fields used:**
| Field | Usage |
|---|---|
| `main.temp` | Temperature in °C |
| `main.humidity` | Humidity % |
| `wind.speed` | Wind speed in m/s |
| `weather[0].description` | Weather condition |
| `sys.sunrise` / `sys.sunset` | Sun times (UTC) |
| `timezone` | Timezone offset for local sun times |

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.0.0          # REST API calls
  lottie: ^3.0.0        # Weather animations
  intl: ^0.19.0         # Date/time formatting
```

---

## 🔧 How It Works

```
User enters city name
        ↓
WeatherService calls OpenWeatherMap API
        ↓
Response parsed into Weather model
        ↓
HomeScreen setState() triggers UI rebuild
        ↓
Dynamic gradient + WeatherCard displayed
        ↓
Lottie animation chosen based on description
```

---

## 🤝 Contributing

Contributions are welcome! Here's how:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m 'Add your feature'`
4. Push to the branch: `git push origin feature/your-feature`
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Muhammad Zia Ullah Khan**  
Flutter Developer & UI/UX Designer

[![LinkedIn](https://img.shields.io/badge/LinkedIn-ziakhanmohmand-blue?style=flat&logo=linkedin)](https://www.linkedin.com/in/ziakhanmohmand/)
[![GitHub](https://img.shields.io/badge/GitHub-ZiaKhanMohmand-black?style=flat&logo=github)](https://github.com/ZiaKhanMohmand/)
[![Behance](https://img.shields.io/badge/Behance-ziakhan89-blue?style=flat&logo=behance)](https://www.behance.net/ziakhan89)

---

## ⭐ Show Your Support

If you found this project helpful, please give it a **star** ⭐ — it means a lot and helps others discover it!

---

_Built with ❤️ using Flutter_