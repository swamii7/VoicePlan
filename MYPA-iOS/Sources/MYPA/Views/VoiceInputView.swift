import SwiftUI
import AVFoundation

struct VoiceInputView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var taskManager: TaskManager
    @ObservedObject var voiceManager: VoiceRecognitionManager
    
    @State private var hasRequestedPermission = false
    @State private var showingConfirmation = false
    @State private var parsedCommand: ParsedCommand?
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Spacer()
                
                VStack(spacing: 20) {
                    ZStack {
                        Circle()
                            .fill(voiceManager.isRecording ? Color.red.opacity(0.2) : Color.blue.opacity(0.2))
                            .frame(width: 150, height: 150)
                        
                        Circle()
                            .fill(voiceManager.isRecording ? Color.red : Color.blue)
                            .frame(width: 100, height: 100)
                        
                        Image(systemName: "mic.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.white)
                    }
                    .scaleEffect(voiceManager.isRecording ? 1.1 : 1.0)
                    .animation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true), value: voiceManager.isRecording)
                    
                    Text(voiceManager.isRecording ? "Listening..." : "Tap to speak")
                        .font(.title2)
                        .fontWeight(.medium)
                }
                .onTapGesture {
                    if hasRequestedPermission {
                        voiceManager.startRecording()
                    } else {
                        requestPermission()
                    }
                }
                
                if !voiceManager.recognizedText.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("You said:")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        
                        Text(voiceManager.recognizedText)
                            .font(.body)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                        
                        Button(action: {
                            processVoiceCommand()
                        }) {
                            Text("Create Task")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                }
                
                if let error = voiceManager.errorMessage {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red)
                        .padding()
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Try saying:")
                        .font(.headline)
                    
                    Group {
                        Text("• \"Remind me to buy groceries tomorrow\"")
                        Text("• \"Create a task call mom at 5pm\"")
                        Text("• \"Schedule meeting with team today\"")
                    }
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                }
                .padding()
            }
            .navigationTitle("Voice Command")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        voiceManager.stopRecording()
                        dismiss()
                    }
                }
            }
            .alert("Task Created", isPresented: $showingConfirmation) {
                Button("OK") {
                    dismiss()
                }
            } message: {
                if let command = parsedCommand {
                    Text("Created: \(command.title)")
                }
            }
        }
        .onAppear {
            requestPermission()
        }
    }
    
    private func requestPermission() {
        voiceManager.requestAuthorization { granted in
            hasRequestedPermission = true
            if !granted {
                voiceManager.errorMessage = "Please enable microphone and speech recognition in Settings"
            }
        }
    }
    
    private func processVoiceCommand() {
        guard let command = VoiceCommandParser.shared.parseCommand(voiceManager.recognizedText) else {
            voiceManager.errorMessage = "Couldn't understand the command. Try again."
            return
        }
        
        var task = Task(
            title: command.title,
            dueDate: command.dueDate
        )
        
        if let dueDate = command.dueDate {
            let notificationId = NotificationManager.shared.scheduleNotification(for: task)
            task.notificationId = notificationId
        }
        
        taskManager.addTask(task)
        parsedCommand = command
        
        speakConfirmation(for: task)
        
        showingConfirmation = true
    }
    
    private func speakConfirmation(for task: Task) {
        let synthesizer = AVSpeechSynthesizer()
        var message = "Task created: \(task.title)"
        
        if let dueDate = task.dueDate {
            message += " for \(task.formattedDueDate)"
        }
        
        let utterance = AVSpeechUtterance(string: message)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = 0.5
        
        synthesizer.speak(utterance)
    }
}

struct VoiceInputView_Previews: PreviewProvider {
    static var previews: some View {
        VoiceInputView(voiceManager: VoiceRecognitionManager())
            .environmentObject(TaskManager())
    }
}
