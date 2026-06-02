//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import Foundation

// MARK: - ModelBaseContactUs
class ModelBaseContactUs: Codable {
    let statusCode: Int
    let message: String
    let data: ModelContact

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message, data
    }

    init(statusCode: Int, message: String, data: ModelContact) {
        self.statusCode = statusCode
        self.message = message
        self.data = data
    }
}

// MARK: - DataClass
class ModelContact: Codable {
    let address, mobile, telephone, email: String

    init(address: String, mobile: String, telephone: String, email: String) {
        self.address = address
        self.mobile = mobile
        self.telephone = telephone
        self.email = email
    }
}
