# 🧑‍💼 Employee Directory App

A full-stack Employee Directory application built with **Flutter** (frontend) and **Laravel** (backend). The app displays all employees and highlights those who have been with the organization for **more than 5 years and are currently active** with a green flag.

---

## 📁 Project Structure

```
employee-directory-app/
├── backend/        # Laravel REST API (PHP + SQLite)
└── flutter/        # Flutter Mobile Application
```

---

## ✨ Features

- 📋 Displays all employees from a REST API
- 🟢 Flags active employees with **5+ years** of experience in **green**
- 🔍 Interactive filter banner — filter by Total / Flagged / Unflagged
- 💎 Premium glassmorphic UI with smooth animations
- ⚡ Clean Architecture with BLoC state management
- 🛡️ Robust error handling — Loading, Empty, Network & Server error states

---

## 🔧 Backend Setup (Laravel + SQLite)

### Prerequisites
- PHP >= 8.1
- Composer
- SQLite (bundled with PHP, no separate install needed)

### Steps

```bash
# 1. Navigate to the backend folder
cd backend/employee-api

# 2. Install dependencies
composer install

# 3. Copy environment file
cp .env.example .env

# 4. Generate app key
php artisan key:generate

# 5. Run database migrations
php artisan migrate

# 6. Seed the database with sample employees
php artisan db:seed

# 7. Start the development server
php artisan serve --host=0.0.0.0 --port=8000
```

The API will be available at: `http://localhost:8000`

### 📌 API Endpoint

| Method | Endpoint         | Description           |
|--------|------------------|-----------------------|
| GET    | `/api/employees` | Returns all employees |

### Sample Response

```json
[
  {
    "id": 1,
    "name": "John Doe",
    "is_active": true,
    "years_of_experience": 7,
    "created_at": "2024-01-01T00:00:00.000000Z",
    "updated_at": "2024-01-01T00:00:00.000000Z"
  }
]
```

### 🗄️ Database Schema

| Column              | Type    | Description                 |
|---------------------|---------|-----------------------------|
| id                  | integer | Auto-increment primary key  |
| name                | string  | Employee name               |
| is_active           | boolean | Whether employee is active  |
| years_of_experience | integer | Years with the organization |
| timestamps          | —       | created_at / updated_at     |

---

## 📱 Flutter App Setup

### Prerequisites
- Flutter SDK **3.10.7** or higher
- Dart SDK
- Android Emulator or Physical Device

### Steps

```bash
# 1. Navigate to the flutter folder
cd flutter

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### ⚙️ Configure API URL

The API base URL is defined in:
```
flutter/lib/core/constants/app_constants.dart
```

Update it to match your machine's local IP before running:

```dart
static String get baseUrl {
  if (kIsWeb) {
    return 'http://127.0.0.1:8000/api';    // Web browser
  }
  return 'http://YOUR_LOCAL_IP:8000/api';  // Android device / emulator
}
```

To find your local IP:
- **Windows**: Run `ipconfig` in PowerShell → look for `IPv4 Address`
- **Android Emulator**: Use `http://10.0.2.2:8000/api`
- **iOS Simulator**: Use `http://127.0.0.1:8000/api`

---

## 🏗️ Flutter Architecture & Tech Stack

This project follows **Clean Architecture** with the following layers:

| Layer        | Location            | Responsibility             |
|--------------|---------------------|----------------------------|
| Presentation | `lib/presentation/` | UI, BLoC state management  |
| Domain       | `lib/domain/`       | Entities, Use Cases        |
| Data         | `lib/data/`         | API calls, Repository impl |
| Core         | `lib/core/`         | Shared utils, constants    |

### Key Packages

| Package      | Version | Purpose          |
|--------------|---------|------------------|
| flutter_bloc | ^9.1.1  | State Management |
| dio          | ^5.9.2  | HTTP Networking  |
| equatable    | ^2.0.8  | Value equality   |
| google_fonts | ^8.1.0  | Sora typography  |

---

## 🎨 Design Highlights

- **Glassmorphism** using `BackdropFilter` + `ImageFilter.blur`
- **Sora** font for a modern fintech-style aesthetic
- `RepaintBoundary` for 60/120 FPS smooth scrolling
- Color-coded employee cards — 🟢 Green for flagged (active + 5+ years)

---

## 🚀 Running the Full App

1. Start the Laravel backend:
   ```bash
   cd backend/employee-api
   php artisan serve --host=0.0.0.0 --port=8000
   ```
2. Update your IP in `flutter/lib/core/constants/app_constants.dart`
3. Run the Flutter app:
   ```bash
   cd flutter
   flutter run
   ```

---

## 👨‍💻 Author

**Nayan Thomas**  
[GitHub](https://github.com/nayanthomas02)
