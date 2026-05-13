# ⚡ Spark — Flutter Chat App

A beautiful, feature-rich mobile chat application built with Flutter.

---

## ✨ Features

- **🌑 Dark Theme** — Polished dark UI with purple accent colors
- **💬 Conversations List** — Pinned chats, unread badges, last message previews
- **🟢 Online Presence** — Real-time online/offline indicators
- **📩 Message Bubbles** — Sent/delivered/read receipts with animated status icons
- **⌨️ Typing Indicator** — Animated 3-dot typing bubble
- **📅 Date Dividers** — Auto-grouped messages by date
- **📌 Pin / Mute** — Long-press context menu on conversations
- **😄 Reactions** — Long-press message to react or delete
- **👤 Profile Screen** — Stats, settings, avatar picker
- **🚀 Splash Screen** — Animated logo intro

---

## 🗂 Project Structure

```
lib/
├── main.dart               # App entry + splash screen
├── theme/
│   └── app_theme.dart      # Colors, typography, ThemeData
├── models/
│   ├── user.dart           # User model + sample data
│   ├── message.dart        # Message model (type, status, reactions)
│   ├── conversation.dart   # Conversation model + sample data
│   └── chat_provider.dart  # ChangeNotifier state management
├── screens/
│   ├── home_screen.dart    # Conversation list + tabs + search
│   ├── chat_screen.dart    # Individual chat view
│   └── profile_screen.dart # User profile & settings
└── widgets/
    ├── user_avatar.dart      # Avatar w/ online dot
    ├── message_bubble.dart   # Message bubble + long-press menu
    └── conversation_tile.dart # Conversation list item
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart ≥ 3.0.0
- Android Studio / VS Code with Flutter extension

### Installation

```bash
# Clone or extract the project
cd chat_app

# Install dependencies
flutter pub get

# Run on device/emulator
flutter run

# Build release APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

### Run on Web (Preview)
```bash
flutter run -d chrome
```

---

## 📦 Dependencies

| Package | Purpose |
|---|---|
| `provider` | State management |
| `google_fonts` | DM Sans typography |
| `intl` | Date/time formatting |
| `image_picker` | Camera & gallery access |
| `emoji_picker_flutter` | Emoji keyboard |
| `flutter_animate` | Animations |
| `uuid` | Unique IDs |
| `timeago` | Relative timestamps |
| `shared_preferences` | Local storage |

---

## 🎨 Design System

| Token | Value |
|---|---|
| Primary | `#6C63FF` (Purple) |
| Secondary | `#FF6584` (Pink) |
| Accent | `#43E97B` (Green) |
| Background | `#0F0E17` |
| Surface | `#1A1828` |
| Card | `#221F35` |
| Font | DM Sans |

---

## 🔧 Customization

- **Change theme colors** → `lib/theme/app_theme.dart`
- **Add more sample chats** → `lib/models/conversation.dart`
- **Add new screens** → `lib/screens/`
- **Connect to real backend** → Replace `ChatProvider` logic with API calls

---

## 📱 Screenshots

The app includes:
1. **Splash Screen** — Animated logo
2. **Home** — Tabbed conversation list with pinned, stories row, search
3. **Chat** — Message bubbles, typing indicator, input bar
4. **Profile** — Stats cards, settings menu

---

Built with ❤️ using Flutter
