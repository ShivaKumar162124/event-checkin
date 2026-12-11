# 🎟️ Event Check-in Application

<p align="center">
  <strong>A Simple and Responsive Event Attendee Check-in System</strong>
</p>

<p align="center">
  Built with Flutter and Dart
</p>

---

## 📌 About the Project

The **Event Check-in Application** is a Flutter-based application designed to simplify attendee check-in at events.

Users can enter their registration codes, validate them, and record successful check-ins. The application also prevents duplicate entries and saves check-in records locally.

## ✨ Key Features

- ✅ Registration code validation
- 🚫 Duplicate check-in prevention
- ⚠️ Empty and invalid input handling
- 📊 Total successful check-in counter
- 📋 Recent check-in history
- 💾 Local data persistence using SharedPreferences
- 📱 Responsive user interface

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Application development |
| Dart | Programming language |
| SharedPreferences | Local data storage |
| Git | Version control |
| GitHub | Source code hosting |
| Netlify | Web deployment |

## 🎫 Demo Registration Codes

The application currently uses these sample registration codes:

| Registration Code | Status |
|---|---|
| EVT1001 | Available for testing |
| EVT1002 | Available for testing |
| EVT1003 | Available for testing |
| EVT1004 | Available for testing |
| EVT1005 | Available for testing |

*Note: These are demonstration codes used in the prototype.*

## 🚀 Live Application

**Try the deployed application here:**

👉 https://gregarious-buttercream-884567.netlify.app

## 💻 Run the Project Locally

**1. Clone the repository**

```bash
git clone https://github.com/ShivaKumar162124/event-checkin.git
```

**2. Navigate to the project folder**

```bash
cd event-checkin
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run -d chrome
```

## 🧪 Testing

Run the following commands to verify the application:

```bash
flutter test
```

```bash
flutter analyze
```

## 🌐 Build for Web

To create a production web build:

```bash
flutter build web --release
```

The generated website files will be available in:

`build/web`

## 💾 Data Storage

The application uses **SharedPreferences** to store checked-in registration codes locally.

Previously recorded check-ins remain available after refreshing or reopening the application in the same browser.

This prototype does not use a shared online database.

## 📂 Project Structure

```text
event_checkin/
├── lib/
│   └── main.dart
├── test/
│   └── widget_test.dart
├── web/
├── android/
├── ios/
├── pubspec.yaml
└── README.md
```

## 🔗 Project Links

- **GitHub Repository:** https://github.com/ShivaKumar162124/event-checkin
- **Live Application:** https://gregarious-buttercream-884567.netlify.app

---

<p align="center">
  <strong>Event Check-in Application</strong>
  <br>
  Developed using Flutter 💙
</p>
