import UIKit

public struct ErrorData {
    
    var message: String
    var status: String?
    var code: Int
        
    init(jsonError: [String: Any]) {
        self.message = jsonError["msg"] as? String ?? ""
        self.status = jsonError["status"] as? String
        self.code = jsonError["code"] as? Int ?? -1
    }
}

public enum URError: Error {
    
    case base
    case api(data: ErrorData)
    case emailAlreadyExists(data: ErrorData)
    case jsonDeserialization
    case exception(description: String)
    
    public var message: String {
        switch self {
        case .base, .jsonDeserialization:
            return "Something went wrong"
        case let .emailAlreadyExists(data):
            return data.message
        case let .api(data):
            return data.message
        case let .exception(description):
            return description
        }
    }
}
