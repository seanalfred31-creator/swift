import Foundation

// MARK: - Data Parsing Examples

class DataParsingExample {
    let jsonParser = JSONParser()
    
    // Example 1: Parse JSON string
    func parseJSONString() {
        print("\n📄 Parsing JSON...\n")
        
        let jsonString = """
        {
            "id": 1,
            "name": "John Doe",
            "email": "john@example.com",
            "created_at": "2024-01-01T00:00:00Z"
        }
        """
        
        guard let data = jsonString.data(using: .utf8) else {
            print("❌ Failed to create data")
            return
        }
        
        do {
            let user: User = try jsonParser.parse(data)
            print("✅ Parsed user:")
            print("  - ID: \(user.id)")
            print("  - Name: \(user.name)")
            print("  - Email: \(user.email)")
        } catch {
            print("❌ Parse error: \(error)")
        }
    }
    
    // Example 2: Parse JSON array
    func parseJSONArray() {
        let jsonString = """
        [
            {"id": 1, "name": "John", "email": "john@example.com"},
            {"id": 2, "name": "Jane", "email": "jane@example.com"}
        ]
        """
        
        guard let data = jsonString.data(using: .utf8) else { return }
        
        do {
            let users: [User] = try jsonParser.parseArray(data)
            print("✅ Parsed \(users.count) users")
            users.forEach { print("  - \($0.name)") }
        } catch {
            print("❌ Parse error: \(error)")
        }
    }
    
    // Example 3: Serialize object to JSON
    func serializeToJSON() {
        let user = User(
            id: 1,
            name: "Jane Doe",
            email: "jane@example.com",
            createdAt: Date()
        )
        
        do {
            let data = try jsonParser.serialize(user)
            if let jsonString = String(data: data, encoding: .utf8) {
                print("✅ Serialized JSON:")
                print(jsonString)
            }
        } catch {
            print("❌ Serialization error: \(error)")
        }
    }
    
    // Example 4: Parse nested JSON
    func parseNestedJSON() {
        let jsonString = """
        {
            "success": true,
            "data": {
                "id": 1,
                "name": "John Doe",
                "email": "john@example.com"
            },
            "message": "User fetched successfully"
        }
        """
        
        guard let data = jsonString.data(using: .utf8) else { return }
        
        do {
            let response: APIResponse<User> = try jsonParser.parse(data)
            print("✅ API Response:")
            print("  - Success: \(response.success)")
            print("  - Message: \(response.message ?? "N/A")")
            if let user = response.data {
                print("  - User: \(user.name)")
            }
        } catch {
            print("❌ Parse error: \(error)")
        }
    }
    
    // Example 5: Handle parsing errors
    func handleParsingErrors() {
        let invalidJSON = """
        {
            "id": "not a number",
            "name": "John"
        }
        """
        
        guard let data = invalidJSON.data(using: .utf8) else { return }
        
        do {
            let _: User = try jsonParser.parse(data)
        } catch {
            print("✅ Caught parsing error (expected):")
            print("  - \(error)")
        }
    }
}

// MARK: - Run Examples
func runDataParsingExamples() {
    let example = DataParsingExample()
    
    print("\n📊 Running Data Parsing Examples...\n")
    
    example.parseJSONString()
    example.parseJSONArray()
    example.serializeToJSON()
    example.parseNestedJSON()
    example.handleParsingErrors()
}
