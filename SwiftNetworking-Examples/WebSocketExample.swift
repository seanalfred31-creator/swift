import Foundation

// MARK: - WebSocket Examples

class WebSocketExample {
    let wsManager = WebSocketManager()
    
    // Example 1: Basic WebSocket connection
    func basicConnection() {
        print("\n🔌 Connecting to WebSocket...\n")
        
        wsManager.onConnect = {
            print("✅ WebSocket connected!")
        }
        
        wsManager.onDisconnect = { error in
            if let error = error {
                print("❌ WebSocket disconnected with error: \(error)")
            } else {
                print("✅ WebSocket disconnected cleanly")
            }
        }
        
        wsManager.onMessage = { message in
            switch message {
            case .text(let text):
                print("📨 Received text: \(text)")
            case .data(let data):
                print("📨 Received data: \(data.count) bytes")
            }
        }
        
        wsManager.connect(to: "wss://echo.websocket.org")
    }
    
    // Example 2: Send text messages
    func sendTextMessages() {
        wsManager.send(text: "Hello, WebSocket!") { error in
            if let error = error {
                print("❌ Send failed: \(error)")
            } else {
                print("✅ Message sent successfully")
            }
        }
    }
    
    // Example 3: Send JSON messages
    func sendJSONMessage() {
        struct ChatMessage: Codable {
            let type: String
            let content: String
            let timestamp: Date
        }
        
        let message = ChatMessage(
            type: "chat",
            content: "Hello from Swift!",
            timestamp: Date()
        )
        
        do {
            try wsManager.sendJSON(message)
            print("✅ JSON message sent")
        } catch {
            print("❌ Failed to send JSON: \(error)")
        }
    }
    
    // Example 4: Ping/Pong for keep-alive
    func keepAlive() {
        wsManager.ping { error in
            if let error = error {
                print("❌ Ping failed: \(error)")
            } else {
                print("✅ Pong received")
            }
        }
    }
    
    // Example 5: Chat application
    func chatApp() {
        wsManager.onConnect = { [weak self] in
            print("✅ Connected to chat server")
            self?.wsManager.send(text: "User joined the chat")
        }
        
        wsManager.onMessage = { message in
            if case .text(let text) = message {
                print("💬 Chat: \(text)")
            }
        }
        
        wsManager.connect(to: "wss://echo.websocket.org")
        
        // Simulate sending messages
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.wsManager.send(text: "Hello everyone!")
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 4) { [weak self] in
            self?.wsManager.send(text: "How is everyone doing?")
        }
    }
}

// MARK: - Run Examples
func runWebSocketExamples() {
    let example = WebSocketExample()
    
    print("\n🔌 Running WebSocket Examples...\n")
    
    example.basicConnection()
    
    // Wait for connection then send messages
    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
        example.sendTextMessages()
        example.sendJSONMessage()
        example.keepAlive()
    }
}
