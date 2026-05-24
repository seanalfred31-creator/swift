# SwiftNetworking-Core

Core networking library with all the essential components.

## Files

- **NetworkManager.swift** - HTTP networking with async/await
- **WebSocketManager.swift** - WebSocket connections
- **DataParser.swift** - JSON, XML, and Property List parsing
- **Models.swift** - Sample data models

## Usage

Import all files into your Xcode project and start using:

```swift
// HTTP Request
let users: [User] = try await NetworkManager.shared.request(
    url: "https://api.example.com/users",
    method: .get
)

// WebSocket
let ws = WebSocketManager()
ws.connect(to: "wss://echo.websocket.org")
ws.send(text: "Hello!")

// JSON Parsing
let parser = JSONParser()
let user: User = try parser.parse(jsonData)
```

## Requirements

- iOS 15.0+ / macOS 12.0+
- Swift 5.5+
