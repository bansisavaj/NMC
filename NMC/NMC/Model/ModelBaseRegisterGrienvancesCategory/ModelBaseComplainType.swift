//
//  ModelBaseComplainType.swift
//  NMC
//
//  Created by bansi savaj on 22/02/24.
//

import Foundation

// MARK: - ModelBaseComplainType
struct ModelBaseComplainType: Codable {
    let statusCode: Int
    let message: String
    let data: [ComplainTypeData]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message, data
    }
}

// MARK: - Datum
struct ComplainTypeData: Codable {
    let csID, csDesc: String

    enum CodingKeys: String, CodingKey {
        case csID = "cs_id"
        case csDesc = "cs_desc"
    }
}
