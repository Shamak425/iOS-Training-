import Foundation
import SwiftData

enum TaskPriority: String,CaseIterable, Identifiable{
    case low = "Low"
    case medium = "Medium"
    case high = "High"
    var id: String{ rawValue }
}

@Model
final class TaskItem{
    var title: String
    var notes: String
    var createdAt: Date
    var dueDate: Date?
    var isCompleted: Bool
    var priorityRaw: String
    
    init(title: String, notes: String="", createdAt: Date = .now, dueDate: Date? = nil, isCompleted: Bool = false, priority: TaskPriority = .medium) {
        self.title = title
        self.notes = notes
        self.createdAt = createdAt
        self.dueDate = dueDate
        self.isCompleted = isCompleted
        self.priorityRaw = priority.rawValue
    }
    
    var priority: TaskPriority{
        get { TaskPriority(rawValue: priorityRaw) ?? .medium}
        set { priorityRaw = newValue.rawValue }
    }
}
