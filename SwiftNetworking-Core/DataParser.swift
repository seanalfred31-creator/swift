import Foundation

// MARK: - Data Parser Protocol
protocol DataParser {
    func parse<T: Decodable>(_ data: Data) throws -> T
    func serialize<T: Encodable>(_ object: T) throws -> Data
}

// MARK: - JSON Parser
class JSONParser: DataParser {
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder
    
    init(dateDecodingStrategy: JSONDecoder.DateDecodingStrategy = .iso8601,
         keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .convertFromSnakeCase) {
        self.decoder = JSONDecoder()
        self.decoder.dateDecodingStrategy = dateDecodingStrategy
        self.decoder.keyDecodingStrategy = keyDecodingStrategy
        
        self.encoder = JSONEncoder()
        self.encoder.dateEncodingStrategy = .iso8601
        self.encoder.keyEncodingStrategy = .convertToSnakeCase
        self.encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
    }
    
    func parse<T: Decodable>(_ data: Data) throws -> T {
        return try decoder.decode(T.self, from: data)
    }
    
    func serialize<T: Encodable>(_ object: T) throws -> Data {
        return try encoder.encode(object)
    }
    
    func parseArray<T: Decodable>(_ data: Data) throws -> [T] {
        return try decoder.decode([T].self, from: data)
    }
    
    func parseJSON(_ data: Data) throws -> Any {
        return try JSONSerialization.jsonObject(with: data, options: [])
    }
}

// MARK: - Property List Parser
class PropertyListParser: DataParser {
    private let decoder: PropertyListDecoder
    private let encoder: PropertyListEncoder
    
    init() {
        self.decoder = PropertyListDecoder()
        self.encoder = PropertyListEncoder()
        self.encoder.outputFormat = .xml
    }
    
    func parse<T: Decodable>(_ data: Data) throws -> T {
        return try decoder.decode(T.self, from: data)
    }
    
    func serialize<T: Encodable>(_ object: T) throws -> Data {
        return try encoder.encode(object)
    }
}

// MARK: - XML Parser Helper
class XMLParserHelper: NSObject, XMLParserDelegate {
    private var currentElement = ""
    private var currentValue = ""
    private var parsedData: [String: Any] = [:]
    
    func parse(data: Data) -> [String: Any]? {
        let parser = XMLParser(data: data)
        parser.delegate = self
        return parser.parse() ? parsedData : nil
    }
    
    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String : String] = [:]) {
        currentElement = elementName
        currentValue = ""
    }
    
    func parser(_ parser: XMLParser, foundCharacters string: String) {
        currentValue += string.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        if !currentValue.isEmpty {
            parsedData[elementName] = currentValue
        }
    }
}
