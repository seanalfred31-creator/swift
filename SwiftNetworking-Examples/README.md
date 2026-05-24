# SwiftNetworking-Examples

Practical examples showing how to use the networking library.

## Files

- **BasicHTTPExample.swift** - GET, POST, PUT, DELETE requests
- **WebSocketExample.swift** - Real-time WebSocket communication
- **DataParsingExample.swift** - JSON parsing and serialization

## Running Examples

Copy the Core files into your project, then run any example:

```swift
// Run HTTP examples
Task {
    await runBasicHTTPExamples()
}

// Run WebSocket examples
runWebSocketExamples()

// Run parsing examples
runDataParsingExamples()
```

## Example Output

```
📡 Running HTTP Examples...

✅ Fetched 10 users
  - Leanne Graham
  - Ervin Howell
  - Clementine Bauch
  ...

✅ User created: John Doe

🔌 Running WebSocket Examples...

✅ WebSocket connected!
📨 Received text: Hello, WebSocket!
✅ Message sent successfully
```

## Quick Start

1. Copy all files from `SwiftNetworking-Core/` to your project
2. Copy any example file you want to try
3. Run the example functions
4. Modify for your own use case

## Requirements

- iOS 15.0+ / macOS 12.0+
- Swift 5.5+
