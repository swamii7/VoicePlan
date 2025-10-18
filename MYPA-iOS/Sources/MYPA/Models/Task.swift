import Foundation

struct Task: Identifiable, Codable {
    var id: UUID
    var title: String
    var description: String
    var dueDate: Date?
    var isCompleted: Bool
    var createdDate: Date
    var notificationId: String?
    
    init(id: UUID = UUID(), title: String, description: String = "", dueDate: Date? = nil, isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.description = description
        self.dueDate = dueDate
        self.isCompleted = isCompleted
        self.createdDate = Date()
        self.notificationId = nil
    }
}

extension Task {
    var formattedDueDate: String {
        guard let dueDate = dueDate else { return "No due date" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: dueDate)
    }
    
    var isOverdue: Bool {
        guard let dueDate = dueDate else { return false }
        return dueDate < Date() && !isCompleted
    }
}
