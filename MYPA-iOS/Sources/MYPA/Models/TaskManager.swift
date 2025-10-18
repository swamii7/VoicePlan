import Foundation
import Combine

class TaskManager: ObservableObject {
    @Published var tasks: [Task] = []
    private let tasksKey = "mypa_tasks"
    
    init() {
        loadTasks()
    }
    
    func addTask(_ task: Task) {
        tasks.append(task)
        saveTasks()
    }
    
    func updateTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
            saveTasks()
        }
    }
    
    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
        if let notificationId = task.notificationId {
            NotificationManager.shared.cancelNotification(identifier: notificationId)
        }
        saveTasks()
    }
    
    func toggleTaskCompletion(_ task: Task) {
        var updatedTask = task
        updatedTask.isCompleted.toggle()
        
        if updatedTask.isCompleted, let notificationId = updatedTask.notificationId {
            NotificationManager.shared.cancelNotification(identifier: notificationId)
        }
        
        updateTask(updatedTask)
    }
    
    var upcomingTasks: [Task] {
        tasks.filter { !$0.isCompleted }
            .sorted { ($0.dueDate ?? Date.distantFuture) < ($1.dueDate ?? Date.distantFuture) }
    }
    
    var completedTasks: [Task] {
        tasks.filter { $0.isCompleted }
            .sorted { $0.createdDate > $1.createdDate }
    }
    
    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: tasksKey)
        }
    }
    
    private func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: tasksKey),
           let decoded = try? JSONDecoder().decode([Task].self, from: data) {
            tasks = decoded
        }
    }
}
