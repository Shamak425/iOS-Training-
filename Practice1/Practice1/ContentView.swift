import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext)
    private var modelContext
    
    
    @Query
    private var items: [Item]
    
    var body: some View {
        NavigationSplitView{
            List{
                ForEach(items){ item in
                    NavigationLink {
                            Text("Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                            Text("\(item.name)")
                    } label: {
                        Text(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
                        TextField("Name", text: Binding(get: {item.name}, set: {item.name=$0}))
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar{
                ToolbarItem(placement: .topBarLeading){
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing){
                    Button(action: addItem){
                        Label("Add Item",systemImage: "plus")
                    }
                }
            }
        } detail: {
            Text("Select an item")
        }
    }
    
    private func addItem(){
        withAnimation {
            let newItem = Item(timestamp: Date(), name: "")
            modelContext.insert(newItem)
        }
    }
    
    private func deleteItems(offSets: IndexSet){
        withAnimation{
            for index in offSets{
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
}
