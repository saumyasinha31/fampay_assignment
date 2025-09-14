# fampay_assignment
Build standalone container using dart and flutter displaying a list of contextual cards


## Features

* Fetch and display contextual cards from API
* Modular MVC architecture with **GetX** for state management
* Persistent storage with **SharedPreferences**
* Custom SVG-based UI components
* "Remind Later" and "Dismiss" card actions
* URL launching for external links

## Tech Stack

* **Flutter** (Dart SDK ^3.7.2)
* **GetX** (state management & dependency injection)
* **HTTP** (API integration)
* **SharedPreferences** (local storage)
* **flutter\_svg** (SVG rendering)
* **url\_launcher** (link handling)

## 📂 Project Structure

```
lib/
├── constants/     # App constants (API endpoints, themes, strings, etc.)
├── controllers/   # GetX controllers for state management
├── models/        # Data models for parsing API responses
├── network/       # API services & network layer
├── ui/            # Screens, widgets, and UI components
├── utils/         # Helper functions & utilities
└── main.dart      # Application entry point
```

##  Getting Started

### Prerequisites

* [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.7.2 or higher)
* Android Studio / VS Code with Flutter extension
* A device/emulator to run the project

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/your-username/fampay_assignment.git
   cd fampay_assignment
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   flutter run
   ```

###Video

https://github.com/user-attachments/assets/47205f04-3ea7-44af-98fa-ba57115d1198





