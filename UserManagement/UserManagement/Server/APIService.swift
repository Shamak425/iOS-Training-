
import Foundation

//customized error
enum APIError: LocalizedError{
    case invalidResponse
    case httpError(Int)
    
    //computed property
    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "The server returned an invalid response"
        case .httpError(let code):
            return "The request failed with http status \(code)"
        }
    }
}

//An apiservice class which has all functions like get,post,put,delete
final class APIService{
    //URL(string: ...)-> create a url from the given string
//    private let baseURL = URL(string: "https://jsonplaceholder.typicode.com/users")!
    private let baseURL = URL(string: "https://jsonplaceholder.typicode.com/users")!
    
    //function to fetch all users
    func fetchUsers() async throws -> [User] {
        print("Starting API request...")
        var request = URLRequest(url: baseURL) // URLRequest -> request we want to send to the server
        request.httpMethod = "GET"
        return try await send(request, decode: [User].self) //decode: decode the response into an array of user objects
    }
    
    //function to create user
    func createUser(name: String, active: Bool) async throws -> User{
        var request = URLRequest(url: baseURL)
        request.httpMethod = "POST"
        //   header value   json format
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(
            UserPayload(name: name, active: active)
        ) // converts this swift object into json data
        
        return try await send(request, decode: User.self)
    }
    
    //update user
    func updateUser(id: Int,name: String,active: Bool) async throws -> User {
        let url = baseURL.appendingPathComponent("\(id)")
        var request = URLRequest(url: url)
        
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(UserPayload( name: name, active: active))
        
        return try await send(request,decode: User.self)
    }
    
    //delete function
    func delete(id: Int) async throws {
        let url = baseURL.appendingPathComponent("\(id)")
        var request = URLRequest(url: url)
        
        request.httpMethod = "DELETE"
        
        //provides a shared URL session for network request
        let (_, response) = try await URLSession.shared.data(for: request)
        try validate(response)
    }
    
    //               <generic type>
    private func send<T: Decodable>(_ request: URLRequest,decode type: T.Type) async throws -> T {
        let(data, response) = try await URLSession.shared.data(for: request)
        
        try validate(response)
        
        return try JSONDecoder().decode(T.self, from: data)
    }
    
    //                      server response
    private func validate(_ response: URLResponse) throws {
        //as? converts general response to http response
        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(http.statusCode) else{
            throw APIError.httpError(http.statusCode)
        }
    }
}
