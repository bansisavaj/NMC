//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Foundation

// MARK: - ModelBaseWardList
class ModelBaseWardList: Codable {
    let statusCode: Int
    let statusMsg: String
    let data: [WardData]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusMsg = "status_msg"
        case data
    }

    init(statusCode: Int, statusMsg: String, data: [WardData]) {
        self.statusCode = statusCode
        self.statusMsg = statusMsg
        self.data = data
    }
}

// MARK: - Datum
class WardData: Codable {
    let wardID: WardID
    let wardDesc: String

    enum CodingKeys: String, CodingKey {
        case wardID = "ward_id"
        case wardDesc = "ward_desc"
    }

    init(wardID: WardID, wardDesc: String) {
        self.wardID = wardID
        self.wardDesc = wardDesc
    }
}

enum WardID: Codable {
    case integer(Int)
    case string(String)

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(Int.self) {
            self = .integer(x)
            return
        }
        if let x = try? container.decode(String.self) {
            self = .string(x)
            return
        }
        throw DecodingError.typeMismatch(WardID.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for WardID"))
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .integer(let x):
            try container.encode(x)
        case .string(let x):
            try container.encode(x)
        }
    }
}
