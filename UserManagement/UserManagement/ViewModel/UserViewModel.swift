import Foundation
import Combine

@MainActor // ensures viewmodel runs on the main actor
//to observe the changes in the viewmodel , when its published property changes
final class UserViewModel: ObservableObject{
    //notifies observers when value changes
    @Published private(set) var users: [User] = []
    //stores name entered by textfield
    @Published var name = ""
    @Published var isActive = true
    
    @Published var selectedUserID: Int?
    //private(set) prevents the view from directly changing it
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    @Published var statusMessage: String?
    
    
    private let api = APIService()
    
    var isEditing: Bool{
        selectedUserID != nil
    }
    
    
    func loadUsers() async {
        isLoading = true
        //executes when function is about to exit
        defer{
            isLoading = false
        }
        
        do{
            users = try await api.fetchUsers()
            statusMessage = "Loaded \(users.count) users."
        }catch{
            errorMessage = error.localizedDescription
        }
    }
    
    func saveUser() async {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedName.isEmpty else{
            errorMessage = " Please enter a name"
            return
        }
        
        isLoading = true
        
        defer {
            isLoading = false
        }
        
        do{
            if let id = selectedUserID{
                let updated = try await api.updateUser(
                    id: id,
                    name: name,
                    active: isActive
                )
                
                if let index = users.firstIndex(where: { $0.id == id}){
                    users[index] = updated
                }
                statusMessage = "User updated"
                
            } else{
                _ = try await api.createUser(
                    name: trimmedName, active: isActive
                )
                let nextId = (users.map{$0.id}.max() ?? 0) + 1
                let createdUser = User(id:nextId,name: trimmedName,active: isActive)
                
                users.append(createdUser)
                statusMessage = "User created."
            }
            clearForm()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func select(_ user: User){
        selectedUserID = user.id
        name = user.name
        isActive = user.active
        statusMessage = "Editing user #\(user.id)."
    }
    
    func deleteUser(_ user: User) async {
        isLoading = true
        defer{
            isLoading = false
        }
        
        do{
            try await api.delete(id: user.id)
            
            users.removeAll() {$0.id == user.id}
            
            if selectedUserID == user.id {
                clearForm()
            }
            
            statusMessage = "User Deleted"
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func clearForm(){
        name=""
        isActive = true
        selectedUserID = nil
    }
}
