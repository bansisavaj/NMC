//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Foundation

// MARK: - ModelBaseStreetList
class ModelBaseStreetList: Codable {
    let statusCode: Int
    let statusMsg: String
    let data: [StreetData]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusMsg = "status_msg"
        case data
    }

    init(statusCode: Int, statusMsg: String, data: [StreetData]) {
        self.statusCode = statusCode
        self.statusMsg = statusMsg
        self.data = data
    }
}

// MARK: - Datum
class StreetData: Codable {
    let streetID: StreetID
    let streetDesc: String

    enum CodingKeys: String, CodingKey {
        case streetID = "street_id"
        case streetDesc = "street_desc"
    }

    init(streetID: StreetID, streetDesc: String) {
        self.streetID = streetID
        self.streetDesc = streetDesc
    }
}

enum StreetID: Codable {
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
        throw DecodingError.typeMismatch(StreetID.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for StreetID"))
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
// MARK: - ModelBaseComplain
class ModelBaseComplain: Codable {
    let statusCode, statusDesc: String

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusDesc = "status_desc"
    }

    init(statusCode: String, statusDesc: String) {
        self.statusCode = statusCode
        self.statusDesc = statusDesc
    }
}

// MARK: - ProfileUser
struct ModelBaseProfileUser: Codable {
    let statusCode: Int
    let message: String
    let data: ProfileData

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message, data
    }
}

// MARK: - DataClass
struct ProfileData: Codable {
    let the0, id, userName, userMobile: String
    let userEmail, age, address: String

    enum CodingKeys: String, CodingKey {
        case the0 = "0"
        case id
        case userName = "user_name"
        case userMobile = "user_mobile"
        case userEmail = "user_email"
        case age, address
    }
}
