# MYPA - My Personal Assistant

A voice-controlled iOS personal assistant app for managing tasks, schedules, and reminders.

## Features

- **Voice Commands**: Use natural language to create tasks and schedule events
- **Task Management**: Create, view, and manage tasks with due dates
- **Smart Notifications**: Get reminders for your scheduled tasks
- **Voice Feedback**: Hear confirmations when tasks are created
- **Natural Language Processing**: Understands commands like "Remind me to buy groceries tomorrow at 5pm"

## How to Use in Xcode

1. **Copy the Project**: Copy the entire `MYPA-iOS` folder to your Mac
2. **Open in Xcode**: 
   - Open Xcode
   - File → Open → Select the `MYPA-iOS` folder
   - Xcode will recognize the Package.swift file
3. **Create Xcode Project** (if needed):
   - Or create a new iOS App project in Xcode
   - Copy all files from `Sources/MYPA` into your Xcode project
   - Copy the `Info.plist` permissions to your project's Info.plist
4. **Configure Permissions**:
   - Ensure the Info.plist includes microphone and speech recognition permissions
5. **Build and Run**:
   - Select an iOS device or simulator
   - Click Run (⌘R)

## Project Structure

```
MYPA-iOS/
├── Sources/
│   └── MYPA/
│       ├── MYPAApp.swift           # Main app entry point
│       ├── Models/
│       │   ├── Task.swift          # Task data model
│       │   └── TaskManager.swift   # Task management logic
│       ├── Services/
│       │   ├── VoiceRecognitionManager.swift  # Speech recognition
│       │   ├── VoiceCommandParser.swift       # Natural language parsing
│       │   └── NotificationManager.swift      # Push notifications
│       └── Views/
│           ├── ContentView.swift      # Main view
│           ├── TaskRow.swift          # Task list item
│           ├── AddTaskView.swift      # Manual task creation
│           └── VoiceInputView.swift   # Voice input interface
├── Package.swift              # Swift Package Manager configuration
├── Info.plist                # App permissions and configuration
└── README.md                 # This file
```

## Voice Command Examples

- "Remind me to buy groceries tomorrow"
- "Create a task call mom at 5pm"
- "Schedule meeting with team today"
- "Add task finish project tonight"
- "Remind me to workout tomorrow at 7am"

## Requirements

- iOS 16.0 or later
- Xcode 14.0 or later
- Swift 5.8 or later
- Microphone access
- Speech recognition permission

## Technologies Used

- **SwiftUI**: Modern declarative UI framework
- **Speech Framework**: iOS speech recognition
- **AVFoundation**: Voice feedback synthesis
- **UserNotifications**: Local push notifications
- **Natural Language**: Intent parsing and understanding
- **Combine**: Reactive programming for state management

## Privacy

All voice processing happens on-device. No voice data is sent to external servers. Tasks are stored locally on your device using UserDefaults.
