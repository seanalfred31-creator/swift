import Foundation

// MARK: - WebSocket Message
enum WebSocketMessage {
    case text(String)
    case data(Data)
}

// MARK: - WebSocket Connection State
enum WebSocketState {
    case disconnected
    case connecting
    case connected
}

// MARK: - WebSocket Manager
class WebSocketManager: NSObject {
    private var webSocketTask: URLSessionWebSocketTask?
    private var session: URLSession?
    private(set) var state: WebSocketState = .disconnected
    
    var onConnect: (() -> Void)?
    var onDisconnect: ((Error?) -> Void)?
    var onMessage: ((WebSocketMessage) -> Void)?
    
    // MARK: - Connect
    func connect(to urlString: String, headers: [String: String]? = nil) {
        guard let url = URL(string: urlString) else {
            print("Invalid WebSocket URL")
            return
        }
        
        state = .connecting
        
        let configuration = URLSessionConfiguration.default
        session = URLSession(configuration: configuration, delegate: self, delegateQueue: OperationQueue())
        
        var request = URLRequest(url: url)
        headers?.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        
        webSocketTask = session?.webSocketTask(with: request)
        webSocketTask?.resume()
        
        receiveMessage()
    }
    
    // MARK: - Disconnect
    func disconnect() {
        webSocketTask?.cancel(with: .goingAway, reason: nil)
        webSocketTask = nil
        session?.invalidateAndCancel()
        session = nil
        state = .disconnected
    }
    
    // MARK: - Send Message
    func send(text: String, completion: ((Error?) -> Void)? = nil) {
        let message = URLSessionWebSocketTask.Message.string(text)
        webSocketTask?.send(message) { error in
            if let error = error {
                print("WebSocket send error: \(error)")
            }
            completion?(error)
        }
    }
    
    func send(data: Data, completion: ((Error?) -> Void)? = nil) {
        let message = URLSessionWebSocketTask.Message.data(data)
        webSocketTask?.send(message) { error in
            if let error = error {
                print("WebSocket send error: \(error)")
            }
            completion?(error)
        }
    }
    
    // MARK: - Send JSON
    func sendJSON<T: Encodable>(_ object: T) throws {
        let encoder = JSONEncoder()
        let data = try encoder.encode(object)
        send(data: data)
    }
    
    // MARK: - Receive Message
    private func receiveMessage() {
        webSocketTask?.receive { [weak self] result in
            switch result {
            case .success(let message):
                switch message {
                case .string(let text):
                    self?.onMessage?(.text(text))
                case .data(let data):
                    self?.onMessage?(.data(data))
                @unknown default:
                    break
                }
                self?.receiveMessage()
                
            case .failure(let error):
                print("WebSocket receive error: \(error)")
                self?.state = .disconnected
                self?.onDisconnect?(error)
            }
        }
    }
    
    // MARK: - Ping
    func ping(completion: ((Error?) -> Void)? = nil) {
        webSocketTask?.sendPing { error in
            completion?(error)
        }
    }
}

// MARK: - URLSessionWebSocketDelegate
extension WebSocketManager: URLSessionWebSocketDelegate {
    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol protocol: String?) {
        state = .connected
        onConnect?()
    }
    
    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didCloseWith closeCode: URLSessionWebSocketTask.CloseCode, reason: Data?) {
        state = .disconnected
        onDisconnect?(nil)
    }
}
