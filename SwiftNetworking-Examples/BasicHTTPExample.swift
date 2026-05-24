import Foundation

// MARK: - Basic HTTP Examples

class BasicHTTPExample {
    
    // Example 1: Simple GET request
    func fetchUsers() async {
        do {
            let users: [User] = try await NetworkManager.shared.request(
                url: "https://jsonplaceholder.typicode.com/users",
                method: .get
            )
            print("✅ Fetched \(users.count) users")
            users.forEach { print("  - \($0.name)") }
        } catch {
            print("❌ Error fetching users: \(error)")
        }
    }
    
    // Example 2: POST request with body
    func createUser(name: String, email: String) async {
        let newUser = ["name": name, "email": email]
        
        do {
            let response: User = try await NetworkManager.shared.request(
                url: "https://jsonplaceholder.typicode.com/users",
                method: .post,
                body: newUser
            )
            print("✅ User created: \(response.name)")
        } catch {
            print("❌ Error creating user: \(error)")
        }
    }
    
    // Example 3: Request with custom headers
    func fetchWithAuth(token: String) async {
        let headers = [
            "Authorization": "Bearer \(token)",
            "X-API-Version": "1.0"
        ]
        
        do {
            struct Response: Codable {
                let message: String
            }
            
            let response: Response = try await NetworkManager.shared.request(
                url: "https://api.example.com/protected",
                method: .get,
                headers: headers
            )
            print("✅ Response: \(response.message)")
        } catch {
            print("❌ Error: \(error)")
        }
    }
    
    // Example 4: PUT request to update data
    func updateUser(id: Int, name: String) async {
        let updates = ["name": name]
        
        do {
            let response: User = try await NetworkManager.shared.request(
                url: "https://jsonplaceholder.typicode.com/users/\(id)",
                method: .put,
                body: updates
            )
            print("✅ User updated: \(response.name)")
        } catch {
            print("❌ Error updating user: \(error)")
        }
    }
    
    // Example 5: DELETE request
    func deleteUser(id: Int) async {
        do {
            struct EmptyResponse: Codable {}
            let _: EmptyResponse = try await NetworkManager.shared.request(
                url: "https://jsonplaceholder.typicode.com/users/\(id)",
                method: .delete
            )
            print("✅ User deleted successfully")
        } catch {
            print("❌ Error deleting user: \(error)")
        }
    }
}

// MARK: - Run Examples
func runBasicHTTPExamples() async {
    let example = BasicHTTPExample()
    
    print("\n📡 Running HTTP Examples...\n")
    
    await example.fetchUsers()
    await example.createUser(name: "John Doe", email: "john@example.com")
    await example.updateUser(id: 1, name: "Jane Doe")
    await example.deleteUser(id: 1)
}
