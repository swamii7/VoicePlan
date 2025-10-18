# MYPA - My Personal Assistant

## Overview
MYPA is a voice-controlled iOS personal assistant app for scheduling, task management, and personalized notifications. The app uses iOS's native Speech framework for voice recognition and natural language processing to create tasks and reminders through voice commands.

## Project Status
**Last Updated:** October 18, 2025

### Current State
- ✅ Complete iOS app implementation with SwiftUI
- ✅ Voice recognition using Speech framework
- ✅ Natural language command parsing
- ✅ Task management with UserDefaults persistence
- ✅ Local push notifications for reminders
- ✅ Voice feedback using AVFoundation
- ✅ Web documentation viewer for code preview

## Project Structure

### MYPA-iOS/
The main iOS application source code:
- **MYPAApp.swift**: Main app entry point
- **Models/**: Data models (Task, TaskManager)
- **Services/**: Voice recognition, notification management, command parsing
- **Views/**: SwiftUI views (ContentView, VoiceInputView, AddTaskView, TaskRow)
- **Package.swift**: Swift Package Manager configuration
- **Info.plist**: Required iOS permissions
- **README.md**: iOS project documentation

### web-viewer/
Web-based documentation viewer:
- **server.js**: Express server for viewing iOS code
- **public/**: HTML, CSS, JavaScript for the viewer interface

## Technologies Used
- **SwiftUI**: Modern iOS UI framework
- **Speech Framework**: Voice recognition
- **AVFoundation**: Voice feedback
- **UserNotifications**: Local push notifications
- **Natural Language**: Command parsing
- **Combine**: Reactive state management
- **Node.js + Express**: Web documentation viewer

## Features
1. 🎙️ Voice Commands - Natural language task creation
2. 📝 Task Management - CRUD operations for tasks
3. 🔔 Smart Notifications - Timely reminders with automatic cancellation
4. 🗣️ Voice Feedback - Audio confirmations
5. 🧠 NLP Processing - Understands complex date/time commands

## Voice Command Examples
- "Remind me to buy groceries tomorrow"
- "Create a task call mom at 5pm"
- "Schedule meeting with team today"
- "Add task finish project tonight"

## How to Use

### For iOS Development
1. Copy the `MYPA-iOS` folder to your Mac
2. Open Xcode and create a new iOS App project
3. Copy all files from `Sources/MYPA` into your project
4. Add Info.plist permissions to your project
5. Build and run on iOS 16.0 or later

### For Code Preview
- The web viewer is running at port 5000
- Browse through the iOS source code in your browser
- View project structure and implementation details

## Recent Changes

### October 18, 2025
- Fixed notification cancellation bug in TaskManager
- Implemented toggleTaskCompletion to cancel notifications when tasks are marked complete
- Created complete iOS app structure with all required files
- Set up web documentation viewer for code preview
- Added proper .gitignore for Swift and Node.js

## Requirements
- iOS 16.0 or later
- Xcode 14.0 or later
- Swift 5.8 or later
- Microphone and speech recognition permissions

## Privacy
All voice processing happens on-device. No voice data is sent to external servers. Tasks are stored locally using UserDefaults.
