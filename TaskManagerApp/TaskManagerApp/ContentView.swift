import SwiftUI
import SwiftData

enum TaskFilter: String,CaseIterable, Identifiable{
    case all = "All"
    case active = "Active"
    case completed = "Completed"
    var id: String { rawValue }
}

struct ContentView: View {
    @Environment(\.modelContext)
    private var modelContext

    @Query(sort: \TaskItem.createdAt, order: .reverse)
    private var tasks: [TaskItem]
    
    @State private var searchText = " "
    @State private var selectedFilter: TaskFilter = .all
    @State private var showingAddTask = false
    
    //visibleTask is a computed property which will execute and return us a value..It will return us a list of taskItems
    private var visibleTasks: [TaskItem] {
        tasks.filter{
            task in
            
            let matchesSearch = searchText.isEmpty ||
            task.title.localizedCaseInsensitiveContains(searchText) ||
            task.notes.localizedCaseInsensitiveContains(searchText)
            
            let matchesFilter: Bool
            switch selectedFilter {
            case .all:
                matchesFilter = true
            case .active:
                matchesFilter = !task.isCompleted
            case .completed:
                matchesFilter = task.isCompleted
            }
            return matchesSearch && matchesFilter
        }
    }
    var body: some View {
        NavigationStack{
            VStack{
                //This picker helps us to select multiple options from the available ones, like all, active and completed arranged in verticle using vstack
                Picker("Filter", selection: $selectedFilter){
                    ForEach(TaskFilter.allCases){
                        filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                
                if visibleTasks.isEmpty {
                    ContentUnavailableView(
                        "No Tasks",
                        systemImage: "checkList",
                        description: Text("Add a task or change your filters.")
                    )
                }else{
                    List{
                        ForEach(visibleTasks){task in
                            NavigationLink{
                                TaskDetailView(task: task)
                            }label: {
                                TaskRowView(task: task)
                            }
                        }
                        .onDelete(perform: deleteTasks)
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("My Tasks") // this is the title of the Navigation Bar...[My Tasks]
            //creates a search bar in the main screen
            .searchable(text: $searchText, prompt: "Search title or notes")
            //adds a Plus Button in the Top ToolBar(using toolbaritem placement -> .topBarTrailing)
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        showingAddTask = true
                    }label: {
                        Label("Add Task", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTask){ // here when we click + symbol, we are able to see new sceen which helps us to add new task
                AddTaskView()
            }
        }
    }
    
    
    private func deleteTasks(at offsets: IndexSet){
        for index in offsets{
            modelContext.delete(visibleTasks[index])
        }
    }
}
