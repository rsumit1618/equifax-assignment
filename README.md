# User Registration & Login POC — Technical Specification & Implementation Guide

[![Flutter Version](https://img.shields.io/badge/Flutter-3.44.4-blue.svg)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-3.12.2-blue.svg)](https://dart.dev)
[![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20MVVM-green.svg)](https://flutter.dev)
[![State Management](https://img.shields.io/badge/State%20Management-Riverpod%203.x-orange.svg)](https://riverpod.dev)
[![Tests](https://img.shields.io/badge/Tests-9%2F9%20Passed-success.svg)](https://flutter.dev)
[![Code Quality](https://img.shields.io/badge/File%20Lines-%E2%89%A4%20150%20lines%2Ffile-brightgreen.svg)](https://flutter.dev)

A production-grade **User Registration & Authentication Proof of Concept (POC)** built with Flutter. Demonstrates a 5-step registration wizard, real-time input validations, password strength checking, keyboard focus traversal, conflict-free multi-user local storage, and a post-registration dashboard.

---

## 📄 1. Technical Specification Document Access

The full official **Technical Specification Document (PDF)** for this POC is included directly within the project repository:

- 📁 **Repository PDF Link**: [docs/User_Registration_Login_POC_Technical_Specification.pdf](docs/User_Registration_Login_POC_Technical_Specification.pdf)
- 🔗 **Absolute File Access Link**: [User_Registration_Login_POC_Technical_Specification.pdf](file:///c:/Users/rsumi/Projects/equifax_assignment/docs/User_Registration_Login_POC_Technical_Specification.pdf)

---

## 📅 2. Project Timeline & Milestones

| Milestone | Date | Status / Scope |
|---|---|---|
| 🚀 **POC Kickoff** | **21 Aug** | Project initial setup, Clean Architecture scaffolding & GoRouter setup |
| 🛠️ **Development Period** | **21 – 25 Aug** | 5-step wizard, validation rules, state management & storage *(weekend excluded)* |
| 🧪 **Buffer & Review Prep** | **26 – 27 Aug** | Code refactoring ($\le 150$ lines/file), unit testing & static analysis audit |
| 📦 **Final POC Submission** | **28 Aug** | Release build preparation & final repository documentation |
| 💬 **Final Review & Discussion** | **28 Aug, 4:00 PM** | Technical review, architecture discussion & live demonstration |

---

## 🎯 3. Objective & Purpose

The primary objective of this POC is to demonstrate an enterprise-grade user onboarding and authentication workflow in Flutter without requiring external backend infrastructure.

### Why Built:
- **Demonstrate Robust Architecture**: Showcase a clean separation of concerns using **Clean Architecture** (Domain, Data, Presentation), **Repository Pattern**, and **MVVM** with **Riverpod**.
- **User Experience & Input Precision**: Enforce real-time inline field validation, keyboard focus traversal, custom space formatters, and password strength evaluation.
- **Data Integrity & Multi-User Support**: Implement conflict-free local persistence (`SharedPreferences` JSON Map) capable of managing multiple registered user accounts without data collisions.
- **Maintainable Standards**: Strictly enforce a modular code constraint where **every Dart file under `lib/` is $\le 150$ lines of code** (61/61 files compliant).

---

## 📸 4. Visual UI Screenshots Gallery

````carousel
![Login Screen](file:///C:/Users/rsumi/.gemini/antigravity/brain/5e7abf7e-65ea-4c3a-8506-b3745ae44827/.user_uploaded/media_1787294896415.jpg)
<!-- slide -->
![Step 1: Personal Information](file:///C:/Users/rsumi/.gemini/antigravity/brain/5e7abf7e-65ea-4c3a-8506-b3745ae44827/.user_uploaded/media_1787294896380.jpg)
<!-- slide -->
![Step 2: Searchable Institution Dropdown](file:///C:/Users/rsumi/.gemini/antigravity/brain/5e7abf7e-65ea-4c3a-8506-b3745ae44827/.user_uploaded/media_1787294896376.jpg)
<!-- slide -->
![Step 4: Credentials & Password Checklist](file:///C:/Users/rsumi/.gemini/antigravity/brain/5e7abf7e-65ea-4c3a-8506-b3745ae44827/.user_uploaded/media_1787294896381.jpg)
````

| Login Screen | Personal Info (Step 1) | Searchable Dropdown | Credentials (Step 4) |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/media_1787294896415.jpg" width="200"/> | <img src="docs/screenshots/media_1787294896380.jpg" width="200"/> | <img src="docs/screenshots/media_1787294896376.jpg" width="200"/> | <img src="docs/screenshots/media_1787294896381.jpg" width="200"/> |

---

## 💡 5. Functional Scope & Features

```mermaid
flowchart LR
    A["Step 1: Personal"] --> B["Step 2: Education"]
    B --> C["Step 3: Address"]
    C --> D["Step 4: Credentials"]
    D --> E["Step 5: Review & Submit"]
    E --> F["Dashboard Home"]
```

### 🔐 Authentication & Login
- **Emp ID / Login ID or Email**: Login via **strictly 6-digit numeric User ID** OR **valid Email format**.
- **Interactive Form Gate**: Sign In button is enabled ONLY when both credentials pass format rules.
- **Clean Logout & Session Reset**: Logging out clears credentials and resets the registration wizard to Step 1 for new registrations.

### 📋 5-Step Registration Wizard
1. **Personal Information**: First/Last Name (min 3 chars), Email, Gender switch (`Male`/`Female`), Date of Birth (DatePicker, age 18–100 years), Age Badge calculation, Primary & Secondary Mobile (`+91` prefix, 10 digits).
2. **Education Details**: Highest Qualification (`readOnly` sheet), Searchable Institution Dropdown Sheet, Passing Year (Calendar Year Picker dialog), Occupation (Autocomplete text field), Experience Dropdown (0 to 30+ Years).
3. **Address Details**: Street Address, Landmark (Optional), City, State, 6-Digit Zip Code, Country (Locked to `'India'`).
4. **Account Credentials**: 6-digit User ID / Email, Password (8–16 chars, upper, lower, digit, special), Confirm Password match verification, Real-time Password Strength Checklist card.
5. **Review & Submit Page**: Full profile detail review card with section edit buttons, and **Register** submission button.

### 🛡️ Custom Input Formatters & Controls
- **`SingleSpaceInputFormatter`**: Prevents leading spaces and consecutive double spaces in textual fields.
- **Space Denial (`FilteringTextInputFormatter.deny(RegExp(r'\s'))`)**: Disallows spaces in Email, Mobile, Zip, User ID, and Password fields.
- **Keyboard Traversal**: `Next` / `Done` keys automatically advance focus to the next input field.

---

## 📝 6. Mandatory Validation Rules Reference

| Field Name | Input Type | Validation Rules & Constraints | Formatters / Controls |
|---|---|---|---|
| **First Name** | Text | Required, min 3, max 50 chars, letters & single spaces only | `SingleSpaceInputFormatter`, `Allow(a-zA-Z\s)` |
| **Last Name** | Text | Required, min 3, max 50 chars, letters & single spaces only | `SingleSpaceInputFormatter`, `Allow(a-zA-Z\s)` |
| **Email Address** | Email | Required, max 50 chars, valid email pattern (`\w+@\w+\.\w+`) | `Deny(\s)` (No spaces allowed) |
| **Gender** | Switch | Required, Male or Female | Custom `GenderSelectionSwitch` |
| **Date of Birth** | DatePicker | Required, user age must be $\ge 18$ and $\le 100$ years | `readOnly` field, DatePicker dialog |
| **Age Badge** | Display | Auto-calculated dynamically from selected Date of Birth | Non-editable visual badge |
| **Primary Phone** | Phone | Required, strictly 10 numeric digits, fixed `+91` prefix | `DigitsOnly`, `Deny(\s)`, `maxLength: 10` |
| **Secondary Phone** | Phone | Optional, strictly 10 numeric digits if entered, `+91` prefix | `DigitsOnly`, `Deny(\s)`, `maxLength: 10` |
| **Highest Degree** | Dropdown | Required, selectable from picker or specify custom if 'Other' | `readOnly` field, Bottom Sheet Picker |
| **Institution** | Search Dropdown | Required, searchable filter list or specify custom if 'Other' | `readOnly` field, Searchable Dropdown |
| **Passing Year** | Year Picker | Required, selectable via year picker dialog | `readOnly` field, `Icons.calendar_month_outlined` |
| **Occupation** | Autocomplete | Required, autocomplete suggestions list | `CustomAutocompleteTextField`, `SingleSpace` |
| **Experience** | Dropdown | Required, selectable from 0 to 30+ years | `readOnly` field, Bottom Sheet Picker |
| **Street Address** | Text | Required, cannot be empty | `SingleSpaceInputFormatter` |
| **Landmark** | Text | Optional | `SingleSpaceInputFormatter` |
| **City** | Text | Required, cannot be empty | `SingleSpaceInputFormatter` |
| **State** | Text | Required, cannot be empty | `SingleSpaceInputFormatter` |
| **Zip Code** | Numeric | Required, strictly 6 digits numeric | `DigitsOnly`, `Deny(\s)`, `maxLength: 6` |
| **Country** | Locked Text | Fixed non-editable value `'India'` | `readOnly: true`, Non-focusable |
| **User ID / Email** | Text / Email | Required, **strictly 6-digit numeric** OR **valid email format** | `Deny(\s)` (No spaces allowed) |
| **Password** | Password | Required, 8–16 chars, $\ge 1$ upper, $\ge 1$ lower, $\ge 1$ digit, $\ge 1$ special | `Deny(\s)`, Real-time strength meter |
| **Confirm Password** | Password | Required, must match exact password string | `Deny(\s)`, Real-time match checker |

---

## 🏗️ 7. Architecture & Code Structure

```
lib/
├── core/
│   ├── constants/        # RoutePaths, AppConstants
│   ├── errors/           # Failure models
│   ├── extensions/       # StringExtensions, ContextExtensions
│   ├── localization/     # AppLocalizations (i18n)
│   ├── router/           # AppRouter (GoRouter setup)
│   ├── storage/          # LocalStorageService (SharedPreferences Multi-User Map)
│   ├── theme/            # AppColors, AppTheme
│   ├── utils/            # AppDateUtils, SingleSpaceInputFormatter
│   └── widgets/          # CustomButton, CustomTextField, BaseScreen, etc.
├── features/
│   ├── auth/
│   │   ├── data/         # DataSources (AuthLocalDataSource), Repositories
│   │   ├── domain/       # UserProfileEntity, AuthRepository interface
│   │   └── presentation/ # Controllers (Riverpod Notifiers), Screens, Widgets
│   └── dashboard/
│       └── presentation/ # DashboardContainerScreen, HomeTab, ProfileTab
└── main.dart
```

---

## ⏱️ 8. Time Estimation Breakdown

| Phase / Module | Description | Estimated Effort |
|---|---|---|
| **Phase 1: Architecture & Setup** | Project structure, GoRouter configuration, AppTheme, i18n localization setup | **4 Hours** |
| **Phase 2: Authentication Engine** | Login Screen, Form controllers, validation gates, AuthLocalDataSource | **3 Hours** |
| **Phase 3: Registration Wizard Screens** | 5 Step screens (Personal, Education, Address, Credentials, Review) | **8 Hours** |
| **Phase 4: Validation & Custom Formatters** | Single-space formatters, space denial, regex validators, password checklist | **5 Hours** |
| **Phase 5: Pickers & Interactive Sheets** | Searchable dropdown sheet, Year Picker dialog, DatePicker restriction | **4 Hours** |
| **Phase 6: Multi-User Local Database** | SharedPreferences JSON Multi-User map storage without data conflicts | **4 Hours** |
| **Phase 7: Dashboard & Profile Protection**| Post-registration field locking, Profile tab editing, Logout reset | **4 Hours** |
| **Phase 8: Audit, Testing & Verification** | Refactoring to $\le 150$ lines/file, unit testing (9/9 passed), analysis audit | **4 Hours** |
| **Total Estimated Effort** | **Full End-to-End Implementation** | **36 Hours (~4.5 Days)** |

---

## 📊 9. Deliverables & Evaluation Breakdown

```mermaid
flowchart TD
    A["Form Validation & Error Handling (20%)"]
    B["Architecture & Repository Pattern (15%)"]
    C["GoRouter Navigation & Smooth UX (15%)"]
    D["State Management Implementation (15%)"]
    E["Code Quality & File Line Limits (15%)"]
    F["UI/UX & Visual Polish (10%)"]
    G["Data Persistence (10%)"]
```

| Evaluation Area | Weight | Assessment Focus |
|---|---|---|
| **Form Validation & Error Handling** | **20%** | Inline field validators, formatters, SnackBars, and real-time button state gates |
| **Architecture & Repository Pattern** | **15%** | Mandatory data layer abstraction via repositories and clean folder layout |
| **GoRouter Navigation & Smooth UX** | **15%** | Declarative routing, keyboard flow, and step retention |
| **State Management Implementation** | **15%** | Clean reactive architecture using Riverpod 3.x |
| **Code Reusability & Quality** | **15%** | Reusable widgets, helper utilities, and strict adherence to file line limits ($\le 150$ lines target) |
| **UI/UX & Visual Polish** | **10%** | Pixel-aligned layouts, responsive cards, and clean typography |
| **Data Persistence** | **10%** | Conflict-free local device storage mapping (`SharedPreferences` JSON Map) |

---

## 🛠️ 10. Technology Stack & Packages

| Layer / Purpose | Library | Version |
|---|---|---|
| **Framework** | Flutter | `3.44.4` (Channel stable, ^3.16.0+ compliant) |
| **SDK** | Dart | `3.12.2` (^3.2.0+ compliant) |
| **State Management** | `flutter_riverpod` | `^3.1.0` |
| **Navigation** | `go_router` | `^17.5.0` (**MANDATORY**) |
| **Functional Programming** | `fpdart` | `^1.2.0` |
| **Reactive Streams** | `rxdart` | `^0.28.0` |
| **Local Database** | `shared_preferences` | `^2.5.5` |
| **Development & Testing** | `flutter_test`, `flutter_lints` | `^6.0.0` |

---

## 🚀 11. How to Run & Verify

```bash
# 1. Clean build cache
flutter clean

# 2. Fetch dependencies
flutter pub get

# 3. Perform static code analysis (0 errors found)
flutter analyze

# 4. Execute unit test suite (9/9 tests passed)
flutter test

# 5. Run the application on connected device / emulator
flutter run
```

---

## 📊 12. Code Quality & Standards

- **File Line Limit**: 100% of 61 Dart files under `lib/` strictly satisfy **$\le 150$ lines of code**.
- **Static Analysis**: Clean `flutter analyze` report with **0 compilation errors**.
- **Automated Testing**: 100% passing test suite across domain models, extension functions, and date utilities.
