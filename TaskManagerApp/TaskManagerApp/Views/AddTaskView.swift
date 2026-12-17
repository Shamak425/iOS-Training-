import SwiftUI
import SwiftData

struct AddTaskView: View{
    @Environment(\.modelContext)
    private var modelContent
    @Environment(\.dismiss)
    private var dismiss
    
    @State private var title = ""
    @State private var notes = ""
    @State private var priority: TaskPriority = .medium
    @State private var includeDueDate = false
    @State private var duedate = Date.now
    @State private var errorMessage: String?
    
    // this get displayed when the showingAddTask is true AddTaskView struct is called
    var body: some View{
        NavigationStack{
            Form{
                Section("Task"){
                    TextField("Title", text: $title)
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("Details"){
                    //helps us to select between priority low,medium,high
                    Picker("Priority", selection: $priority){
                        ForEach(TaskPriority.allCases){
                            item in
                            Text(item.rawValue).tag(item)
                        }
                    }
                    
                    //used to display the Set due date as toggle
                    Toggle("Set due Date", isOn: $includeDueDate)
                    
                    if includeDueDate{
                        //used to display a date picker
                        DatePicker("Due Date", selection: $duedate,displayedComponents: .date)
                    }
                }
                if let errorMessage{
                    Section{
                        Text(errorMessage).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancel"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("Save"){ saveTask() }
                        .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
    
    private func saveTask(){
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else{
            errorMessage = "Please enter a task title."
            return
        }
        let task = TaskItem(
            title: cleanTitle,
            notes: notes,
            dueDate: includeDueDate ? duedate : nil,
            priority: priority
        )
        modelContent.insert(task)
        dismiss()
        
    }
}

