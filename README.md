# FarmerEats - SowLab Assignment

A modern Flutter application developed as part of the SowLab assignment. This app implements a comprehensive, state-managed multi-step registration and authentication flow for farmers and vendors, adhering to Clean Architecture principles.

## 🚀 Features

*   **Splash & Onboarding:** Engaging introduction flow for new users.
*   **Authentication Flow:**
    *   Secure Login
    *   Forgot Password
    *   OTP Verification
    *   Reset Password
*   **Multi-Step Registration:** A dynamic, state-preserved registration process containing:
    1.  **Personal Information:** Basic user details.
    2.  **Farm Details:** Location and operational specifics.
    3.  **Verification:** Document upload functionality.
    4.  **Working Hours:** Flexible scheduling selection.
    5.  **Confirmation:** Registration success feedback.
*   **Home Screen:** Main dashboard mapped upon successful authentication.

## 🏗 Architecture

The project strictly follows **Clean Architecture** combined with a **Feature-First** directory structure to ensure scalability, maintainability, and testability.

*   `core/`: Contains app-level configurations, network clients (`Dio`), theme settings (`AppTheme`), and constants.
*   `data/`: Handles data retrieval, API services (`AuthApiService`), and data transfer objects.
*   `domain/`: Contains core business logic, entities, and repository abstractions (`AuthRepository`).
*   `presentation/`: Contains UI components, widgets, screens, and state management providers (`Riverpod`).

## 🛠 Tech Stack & Dependencies

*   **Framework:** Flutter (SDK `^3.11.1`)
*   **State Management:** [Riverpod](https://riverpod.dev) (`flutter_riverpod`)
*   **Networking:** [Dio](https://pub.dev/packages/dio) for robust API requests.
*   **Local Storage:** [Shared Preferences](https://pub.dev/packages/shared_preferences) for caching tokens and maintaining user session context.
*   **UI / UX Enhancements:**
    *   `google_fonts`: Custom premium typography.
    *   `flutter_svg`: Scalable vector graphics rendering.
    *   `smooth_page_indicator`: Interactive onboarding pointers.
    *   `pinput`: Elegant pin code input for OTP verification.
    *   `font_awesome_flutter`: Comprehensive icon sets.
*   **Device Integration:** `file_picker` for document selection during the verification phase.

## 💻 Getting Started

### Prerequisites
* Ensure you have [Flutter installed](https://docs.flutter.dev/get-started/install).

### Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/nitinjha607/sowlab_assignment.git
   ```
2. Navigate to the project directory:
   ```bash
   cd sowlab_assignment
   ```
3. Install the required dependencies:
   ```bash
   flutter pub get
   ```
4. Run the application:
   ```bash
   flutter run
   ```

## 📝 About

This project was built to demonstrate proficiency in building scalable standard applications with Flutter, mastering state management across highly-coupled screens, and organizing codebases with Clean Architecture.
