<div align="center">

<!-- Branded Hero Banner -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:21384A,50:396685,100:79ADAD&height=220&section=header&text=CodeAlpha%20Flashcard%20Quiz%20App&fontSize=36&fontColor=F0F6FC&fontAlignY=38&desc=Cross-Platform%20Flutter%20Study%20and%20Deck%20Management%20App&descSize=16&descAlignY=58&animation=fadeIn" width="100%" alt="CodeAlpha Flashcard Quiz App Banner" />

<br />

<!-- Unified Brand Badge Strip -->
<p>
  <img src="https://img.shields.io/badge/Flutter-Cross--Platform-396685?style=for-the-badge&logo=flutter&logoColor=79ADAD&labelColor=21384A" alt="Flutter Cross-Platform" />
  <img src="https://img.shields.io/badge/Dart-%5E3.10.4-396685?style=for-the-badge&logo=dart&logoColor=79ADAD&labelColor=21384A" alt="Dart ^3.10.4" />
  <img src="https://img.shields.io/badge/State-Provider%20%5E6.1.1-396685?style=for-the-badge&logo=flutter&logoColor=79ADAD&labelColor=21384A" alt="Provider ^6.1.1" />
  <img src="https://img.shields.io/badge/Storage-SharedPreferences%20%5E2.2.2-396685?style=for-the-badge&logo=files&logoColor=79ADAD&labelColor=21384A" alt="SharedPreferences ^2.2.2" />
  <img src="https://img.shields.io/badge/UI-Material%203-396685?style=for-the-badge&logo=materialdesign&logoColor=79ADAD&labelColor=21384A" alt="Material 3" />
  <img src="https://img.shields.io/badge/Version-1.0.0%2B1-396685?style=for-the-badge&logo=semver&logoColor=79ADAD&labelColor=21384A" alt="Version 1.0.0+1" />
</p>

<!-- Quick Navigation -->
<p>
  <a href="#overview">Overview</a> •
  <a href="#features">Features</a> •
  <a href="#tech-stack">Tech Stack</a> •
  <a href="#architecture">Architecture</a> •
  <a href="#getting-started">Getting Started</a> •
  <a href="#project-structure">Project Structure</a>
</p>

</div>

---

## Overview

**CodeAlpha Flashcard Quiz App** (`code_alpha_flashcard_quiz_app`, `v1.0.0+1`) is a lightweight, cross-platform Flutter application designed for focused self-study and flashcard deck management. Built for the CodeAlpha App Development Internship, the app pairs a distraction-free **Study Mode** featuring smooth 3D card flip animations with a **Manage Cards** workspace for creating, searching, editing, and deleting flashcards persisted locally on-device.

The application adopts Material 3 (`useMaterial3: true`) with dedicated light and dark color schemes that automatically follow the operating system theme (`ThemeMode.system`), and includes project scaffolding for **Android**, **iOS**, **Web**, **Linux**, **macOS**, and **Windows**.

> For full functional and non-functional specification details, see the included requirements document: [`CodeAlpha_FlashcardQuizApp_SRS.pdf`](./CodeAlpha_FlashcardQuizApp_SRS.pdf).

---

## Features

All features below reflect the current implementation in [`lib/`](./lib).

### Study Mode
- **3D Flip Flashcards** — Interactive dual-sided cards (`Question` front / `Answer` back) rendered in [`FlashcardWidget`](./lib/widgets/flashcard_widget.dart) with a 450ms `Curves.easeInOutCubic` Y-axis perspective rotation (`Matrix4` + `AnimatedBuilder`).
- **Dual Flip Triggers** — Flip the active card by tapping directly on the card surface or pressing the **Show Answer / Show Question** button in [`StudyScreen`](./lib/screens/study_screen.dart).
- **Circular Deck Navigation** — Cycle through cards with **Previous** and **Next** controls that wrap seamlessly around the deck and disable automatically when fewer than two cards exist.
- **Automatic Front-Side Reset** — Navigating to an adjacent card or switching bottom navigation tabs automatically resets the card to its question side (`resetFlip()`).
- **Session Progress Indicator** — Displays the current card counter (`Card X of Y`) paired with a Material `LinearProgressIndicator`.
- **Quick Add & Empty State** — Includes a header quick-add action (`add_card`) and an empty-deck placeholder prompting users to add their first flashcard.
- **Scrollable Card Body** — Long questions and answers scroll smoothly within the fixed-height card container via `SingleChildScrollView` with `BouncingScrollPhysics`.

### Deck Management (CRUD)
- **Create & Edit Modal Form** — Unified [`ManageCardDialog`](./lib/widgets/manage_card_dialog.dart) for adding new cards and editing existing ones, with non-empty field validation, whitespace trimming, and floating `SnackBar` confirmation messages.
- **Deck Overview List** — Scrollable list in [`ManageScreen`](./lib/screens/manage_screen.dart) displaying every card's labeled `QUESTION` and `ANSWER` content with inline edit and delete actions.
- **Real-Time Search Filtering** — Case-insensitive search bar filtering cards across both front (question) and back (answer) text, with a quick-clear button and dedicated empty / no-results states.
- **Safe Deletion with Confirmation** — Permanent card deletion guarded by a confirmation `AlertDialog`, automatic active-index clamping when removing cards, and `SnackBar` feedback.

### Persistence, Starter Content & Adaptive UI
- **Local Client Storage** — Flashcards are serialized to JSON and persisted via `shared_preferences` under the storage key `code_alpha_flashcards` in [`FlashcardProvider`](./lib/providers/flashcard_provider.dart).
- **Preloaded Starter Deck** — On first launch (or if reading local storage fails), the app seeds 4 computer science and Flutter flashcards automatically.
- **System-Adaptive Material 3 Theming** — Automatically switches between Light (Slate 50 background, Indigo/Teal accents) and Dark (Slate 900/800 surfaces, Indigo/Teal accents) themes based on device settings, accompanied by a system brightness indicator icon in the app bar.
- **Persistent Tab Navigation** — [`MainNavigationShell`](./lib/main.dart) uses `IndexedStack` with a Material 3 `NavigationBar` to preserve screen state across **Study Mode** and **Manage Cards**.

<details>
<summary><strong>Preloaded Starter Cards (4 default cards)</strong></summary>

<br />

| ID | Front (Question) | Back (Answer) |
| :--- | :--- | :--- |
| `default_1` | What does HTML stand for? | HyperText Markup Language - the standard markup language for documents designed to be displayed in a web browser. |
| `default_2` | What is the search time complexity of a Balanced Binary Search Tree (BST)? | O(log n) - because at each step, you eliminate half of the remaining elements from the search space. |
| `default_3` | What is Flutter? | Google's open-source UI software development kit (SDK) used to develop cross-platform applications from a single codebase. |
| `default_4` | What is Dart? | A client-optimized, object-oriented, class-defined programming language developed by Google, used heavily to build Flutter applications. |

</details>

<details>
<summary><strong>SRS Requirements Traceability</strong></summary>

<br />

| Requirement | Description | Implementation |
| :--- | :--- | :--- |
| `FR-1.1` | Dual-sided flashcard (Front question / Back answer) | [`Flashcard`](./lib/models/flashcard.dart), [`FlashcardWidget`](./lib/widgets/flashcard_widget.dart) |
| `FR-1.2` | Visible **Show Answer** / **Show Question** flip toggle | [`StudyScreen`](./lib/screens/study_screen.dart), [`FlashcardProvider.toggleFlip`](./lib/providers/flashcard_provider.dart) |
| `FR-1.3` | Responsive **Next** and **Previous** deck navigation | [`StudyScreen`](./lib/screens/study_screen.dart), [`FlashcardProvider.nextCard` / `previousCard`](./lib/providers/flashcard_provider.dart) |
| `FR-1.4` | Auto-reset flip state to Front side on card navigation | [`FlashcardProvider`](./lib/providers/flashcard_provider.dart), [`MainNavigationShell`](./lib/main.dart) |
| `FR-2.1` | Create new flashcard via validated form | [`ManageCardDialog`](./lib/widgets/manage_card_dialog.dart), [`FlashcardProvider.addCard`](./lib/providers/flashcard_provider.dart) |
| `FR-2.2` | Consolidated list view of stored flashcards | [`ManageScreen`](./lib/screens/manage_screen.dart) |
| `FR-2.3` | Edit existing flashcard question/answer text | [`ManageCardDialog`](./lib/widgets/manage_card_dialog.dart), [`FlashcardProvider.updateCard`](./lib/providers/flashcard_provider.dart) |
| `FR-2.4` | Permanently delete flashcard from local storage | [`ManageScreen`](./lib/screens/manage_screen.dart), [`FlashcardProvider.deleteCard`](./lib/providers/flashcard_provider.dart) |
| `NFR-1.1` | High-clarity Material 3 Light & Dark themes | [`FlashcardQuizApp`](./lib/main.dart) |
| `NFR-1.2` | Scrollable, responsive layouts across screen sizes | [`StudyScreen`](./lib/screens/study_screen.dart), [`ManageScreen`](./lib/screens/manage_screen.dart) |
| `NFR-2.1` | Local persistence across application restarts | [`FlashcardProvider`](./lib/providers/flashcard_provider.dart) (`shared_preferences`) |

</details>

---

## Tech Stack

| Category | Technology | Version / Constraint | Role in Project |
| :--- | :--- | :--- | :--- |
| **Framework** | Flutter (`stable` channel) | Material 3 (`useMaterial3: true`) | Cross-platform UI rendering & animations |
| **Language** | Dart | `^3.10.4` | Application logic, models, and tests |
| **State Management** | [`provider`](https://pub.dev/packages/provider) | `^6.1.1` | Reactive `ChangeNotifier` state distribution |
| **Local Persistence** | [`shared_preferences`](https://pub.dev/packages/shared_preferences) | `^2.2.2` | On-device JSON key-value deck storage |
| **Iconography** | Material Icons & `cupertino_icons` | `^1.0.8` | Platform and Material UI icons |
| **Testing** | `flutter_test` | Flutter SDK | Unit and widget tests (`test/widget_test.dart`) |
| **Static Analysis** | `flutter_lints` | `^6.0.0` | Recommended Flutter lint rules (`analysis_options.yaml`) |
| **Target Platforms** | Android, iOS, Web, Linux, macOS, Windows | Java/Kotlin 17 (Android) | Multi-platform Flutter runner targets |

---

## Architecture

The application follows a clean, layered Flutter architecture separating **UI presentation**, **reactive state management**, and **data modeling / local persistence**:

```mermaid
flowchart TB
    classDef navy fill:#21384A,stroke:#79ADAD,stroke-width:1.5px,color:#F0F6FC
    classDef blue fill:#396685,stroke:#79ADAD,stroke-width:1.5px,color:#F0F6FC
    classDef teal fill:#21384A,stroke:#79ADAD,stroke-width:2px,color:#79ADAD

    Entry["main.dart<br/>ChangeNotifierProvider + FlashcardQuizApp"]:::navy
    Shell["MainNavigationShell<br/>IndexedStack + Material 3 NavigationBar"]:::navy

    Study["StudyScreen<br/>Progress, Flip Controls & Navigation"]:::blue
    Manage["ManageScreen<br/>Searchable Card List & Delete Dialog"]:::blue

    CardWidget["FlashcardWidget<br/>3D Y-Axis Flip Animation"]:::blue
    Dialog["ManageCardDialog<br/>Create / Edit Validated Form"]:::blue

    Provider["FlashcardProvider (ChangeNotifier)<br/>_cards, _currentIndex, _isFlipped, _isLoading"]:::teal
    Model["Flashcard Model<br/>id, front, back • toJson / fromJson / copyWith"]:::navy
    Storage[("SharedPreferences<br/>Key: code_alpha_flashcards (JSON)")]:::navy

    Entry --> Shell
    Shell --> Study
    Shell --> Manage

    Study --> CardWidget
    Study --> Dialog
    Manage --> Dialog

    Study <-->|Consumer / Actions| Provider
    Manage <-->|Consumer / Actions| Provider
    Dialog -->|addCard / updateCard| Provider

    Provider --> Model
    Provider <-->|jsonEncode / jsonDecode| Storage
```

### Architectural Highlights

- **Entry & Navigation ([`lib/main.dart`](./lib/main.dart))**: Initializes `WidgetsFlutterBinding`, registers a single root `ChangeNotifierProvider<FlashcardProvider>`, configures system-driven Material 3 Light/Dark themes, and hosts `StudyScreen` and `ManageScreen` inside an `IndexedStack`.
- **Centralized State ([`lib/providers/flashcard_provider.dart`](./lib/providers/flashcard_provider.dart))**: `FlashcardProvider` owns the deck list, active card index, flip state, and loading flag. All deck mutations (`addCard`, `updateCard`, `deleteCard`) serialize and flush the updated deck to `SharedPreferences` before notifying listeners.
- **Immutable Data Model ([`lib/models/flashcard.dart`](./lib/models/flashcard.dart))**: `Flashcard` is an immutable value class (`id`, `front`, `back`) providing `fromJson`, `toJson`, and `copyWith` helpers.
- **Decoupled Animation Lifecycle ([`lib/widgets/flashcard_widget.dart`](./lib/widgets/flashcard_widget.dart))**: `FlashcardWidget` manages its own `AnimationController` (450ms) and compares `oldWidget.card.id != widget.card.id` inside `didUpdateWidget` so switching cards snaps immediately to the new card's front without replaying a reverse flip transition.

---

## Getting Started

### Prerequisites

- **Flutter SDK** (`stable` channel) including **Dart `^3.10.4`**
- Platform toolchain for your desired target (e.g., Android Studio / Android SDK, Xcode for iOS/macOS, Chrome for Web, or Linux/Windows desktop build tools)

Verify your environment before running:

```bash
flutter doctor
```

### Installation & Running

1. **Clone the repository**

   ```bash
   git clone https://github.com/omarek386/CodeAlpha_FlashcardQuizApp.git
   cd CodeAlpha_FlashcardQuizApp
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **List available target devices**

   ```bash
   flutter devices
   ```

4. **Run the application**

   ```bash
   flutter run
   ```

   To target a specific platform explicitly:

   ```bash
   flutter run -d chrome    # Web
   flutter run -d linux     # Linux desktop
   flutter run -d macos     # macOS desktop
   flutter run -d windows   # Windows desktop
   ```

### Static Analysis & Tests

Run the Dart analyzer using the rules in [`analysis_options.yaml`](./analysis_options.yaml):

```bash
flutter analyze
```

Run the unit and widget test suite defined in [`test/widget_test.dart`](./test/widget_test.dart):

```bash
flutter test
```

The test suite covers:
- **Unit tests** for `Flashcard.toJson`, `Flashcard.fromJson`, and `Flashcard.copyWith`.
- **Widget tests** verifying initial preloaded deck rendering, **Next** card cycling, and **Show Answer / Show Question** flip state toggling using mocked `SharedPreferences`.

---

## Project Structure

```text
CodeAlpha_FlashcardQuizApp/
├── lib/
│   ├── main.dart                          # App entrypoint, Material 3 themes, MainNavigationShell
│   ├── models/
│   │   └── flashcard.dart                 # Immutable Flashcard model (JSON & copyWith)
│   ├── providers/
│   │   └── flashcard_provider.dart        # ChangeNotifier state, CRUD, & SharedPreferences storage
│   ├── screens/
│   │   ├── study_screen.dart              # Active study view, progress bar, flip & nav controls
│   │   └── manage_screen.dart             # Searchable deck manager, edit triggers & delete dialog
│   └── widgets/
│       ├── flashcard_widget.dart          # Interactive 3D flip flashcard widget
│       └── manage_card_dialog.dart        # Validated create/edit flashcard modal dialog
├── test/
│   └── widget_test.dart                   # Model unit tests & state/UI widget tests
├── android/                               # Android runner & Gradle (Kotlin DSL, Java 17)
├── ios/                                   # iOS runner & Xcode project
├── web/                                   # Web entrypoint, manifest, & PWA icons
├── linux/                                 # Linux desktop runner (CMake)
├── macos/                                 # macOS desktop runner
├── windows/                               # Windows desktop runner (CMake)
├── analysis_options.yaml                  # Flutter lint configuration (flutter_lints ^6.0.0)
├── pubspec.yaml                           # Package metadata, SDK constraint & dependencies
├── pubspec.lock                           # Resolved dependency lockfile
├── CodeAlpha_FlashcardQuizApp_SRS.pdf     # Software Requirements Specification document
└── README.md                              # Project documentation
```

---

<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:21384A,50:396685,100:79ADAD&height=110&section=footer" width="100%" alt="Footer Wave" />
</div>
