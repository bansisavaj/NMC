//
//  ModelBaseRegisterGrienvancesCategory.swift
//  NMC
//
//  Created by bansi savaj on 12/07/23.
//

import Foundation

// MARK: - ModelBaseRegisterGrienvancesCategory
class ModelBaseRegisterGrienvancesCategory: Codable {
    let statusCode: Int
    let message: String
    let data: [RegisterGrienvancesCategory]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message, data
    }

    init(statusCode: Int, message: String, data: [RegisterGrienvancesCategory]) {
        self.statusCode = statusCode
        self.message = message
        self.data = data
    }
}

// MARK: - Datum
class RegisterGrienvancesCategory: Codable {
    let catID, description: String

    enum CodingKeys: String, CodingKey {
        case catID = "cat_id"
        case description
    }

    init(catID: String, description: String) {
        self.catID = catID
        self.description = description
    }
}
