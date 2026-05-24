import Foundation

// MARK: - Sample Models

struct User: Codable {
    let id: Int
    let name: String
    let email: String
    let createdAt: Date?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case email
        case createdAt = "created_at"
    }
}

struct Post: Codable {
    let id: Int
    let userId: Int
    let title: String
    let body: String
    let publishedAt: Date?
}

struct APIResponse<T: Codable>: Codable {
    let success: Bool
    let data: T?
    let message: String?
    let errors: [String]?
}

struct PaginatedResponse<T: Codable>: Codable {
    let data: [T]
    let page: Int
    let perPage: Int
    let total: Int
    let totalPages: Int
}

struct ErrorResponse: Codable {
    let error: String
    let code: Int
    let details: [String]?
}
