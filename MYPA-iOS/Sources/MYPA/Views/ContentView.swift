import SwiftUI

struct ContentView: View {
    @EnvironmentObject var taskManager: TaskManager
    @StateObject private var voiceManager = VoiceRecognitionManager()
    @State private var showingAddTask = false
    @State private var showingVoiceInput = false
    @State private var selectedSegment = 0
    
    var body: some View {
        NavigationView {
            VStack {
                Picker("Tasks", selection: $selectedSegment) {
                    Text("Upcoming").tag(0)
                    Text("Completed").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                if selectedSegment == 0 {
                    upcomingTasksList
                } else {
                    completedTasksList
                }
                
                Spacer()
                
                voiceButton
            }
            .navigationTitle("MYPA")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddTask = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) {
                AddTaskView()
            }
            .sheet(isPresented: $showingVoiceInput) {
                VoiceInputView(voiceManager: voiceManager)
            }
        }
    }
    
    private var upcomingTasksList: some View {
        Group {
            if taskManager.upcomingTasks.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "checkmark.circle")
                        .font(.system(size: 60))
                        .foregroundColor(.gray)
                    Text("No upcoming tasks")
                        .font(.headline)
                        .foregroundColor(.gray)
                    Text("Use voice command or tap + to add a task")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(taskManager.upcomingTasks) { task in
                        TaskRow(task: task)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    taskManager.deleteTask(task)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                            .swipeActions(edge: .leading) {
                                Button {
                                    taskManager.toggleTaskCompletion(task)
                                } label: {
                                    Label("Complete", systemImage: "checkmark")
                                }
                                .tint(.green)
                            }
                    }
                }
                .listStyle(PlainListStyle())
            }
        }
    }
    
    private var completedTasksList: some View {
        Group {
            if taskManager.completedTasks.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "tray")
                        .font(.system(size: 60))
                        .foregroundColor(.gray)
                    Text("No completed tasks")
                        .font(.headline)
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(taskManager.completedTasks) { task in
                        TaskRow(task: task)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    taskManager.deleteTask(task)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }
                .listStyle(PlainListStyle())
            }
        }
    }
    
    private var voiceButton: some View {
        Button(action: {
            showingVoiceInput = true
        }) {
            HStack {
                Image(systemName: "mic.fill")
                    .font(.title2)
                Text("Voice Command")
                    .font(.headline)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(TaskManager())
    }
}
