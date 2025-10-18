import SwiftUI

struct TaskRow: View {
    let task: Task
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? .green : .gray)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(task.title)
                        .font(.headline)
                        .strikethrough(task.isCompleted)
                    
                    if !task.description.isEmpty {
                        Text(task.description)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    if let dueDate = task.dueDate {
                        HStack {
                            Image(systemName: "clock")
                                .font(.caption)
                            Text(task.formattedDueDate)
                                .font(.caption)
                        }
                        .foregroundColor(task.isOverdue ? .red : .blue)
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}

struct TaskRow_Previews: PreviewProvider {
    static var previews: some View {
        List {
            TaskRow(task: Task(
                title: "Sample Task",
                description: "This is a sample task",
                dueDate: Date()
            ))
        }
    }
}
