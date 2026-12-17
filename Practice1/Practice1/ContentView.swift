import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext)
    private var modelContext
    
    
    @Query(sort: \Item.timestamp, order: .reverse)
    private var items: [Item]
    
    @State private var selectedDob = Date()
    @State private var errorMessage: String?
    
    var body: some View {
        NavigationSplitView{
            List{
                ForEach(items){ item in
                    NavigationLink {
                        Text("Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                        Text("\(item.name)")
                    } label: {
                        VStack(alignment: .leading, spacing: 15){
                            TextField("Name", text: Binding(
                                get: {item.name},
                                set: {item.name = $0 }
                            )).font(.title3).textFieldStyle(.roundedBorder)
                            
                            if !item.name.trimmingCharacters(in: .whitespaces).isEmpty{
                            Text(item.timestamp,format: Date.FormatStyle(date: .numeric, time: .standard))
                                .font(.caption)
                                .foregroundStyle(.primary)
                            
                            
                            DatePicker(
                                "Select your DOB",
                                selection: Binding(
                                    get: {item.dob}, set: {item.dob = $0}
                                ),
                                in: ...Date(),
                                displayedComponents: .date
                            )
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 8)
                        
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("Item List")
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarLeading){
                    Button(action: addItem){
                        Label("Add Item",systemImage: "plus")
                    }
                }
            }
        } detail: {
            Text("Select an item")
        }
        .alert("Validation Error",isPresented: Binding(
            get: {errorMessage != nil}, set: { if !$0 { errorMessage = nil}}
        )){
            Button("OK",role: .cancel){
                errorMessage = nil
            }
        }message: {
            Text(errorMessage ?? "")
        }
    }
    
     func addItem(){
        do{
            if let lastItem = items.first{
                try validateName(lastItem.name)
            }
            
            let newItem = Item(timestamp: Date(), name: "",dob: selectedDob)
            modelContext.insert(newItem)
            
        } catch {
            handleError(error)
        }
    }
    
     func deleteItems(offSets: IndexSet){
        withAnimation{
            for index in offSets{
                modelContext.delete(items[index])
            }
        }
    }
    
     func validateName(_ name: String) throws {
        let newName = name.trimmingCharacters(in: .whitespaces)
        
        guard !newName.isEmpty else{
            throw ValidationError.EmptyName
        }
        
    }
    
     func handleError(_ error: Error){
        switch error{
        case ValidationError.EmptyName:
            errorMessage = "Name cannot be empty"
        default:
            errorMessage = "Something went wrong"
        }
    }
}

#Preview {
    ContentView()
}
