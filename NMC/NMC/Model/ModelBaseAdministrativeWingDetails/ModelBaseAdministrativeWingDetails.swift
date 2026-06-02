//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import Foundation

// MARK: - ModelBaseAdministrativeWingDetails
class ModelBaseAdministrativeWingDetails: Codable {
    let statusCode: Int
    let statusMsg: String
    let data: [AdministrativeWingDetails]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusMsg = "status_msg"
        case data
    }

    init(statusCode: Int, statusMsg: String, data: [AdministrativeWingDetails]) {
        self.statusCode = statusCode
        self.statusMsg = statusMsg
        self.data = data
    }
}

// MARK: - AdministrativeWingDetails
class AdministrativeWingDetails: Codable {
    let id, name, designation: String
    let telephone: String
    let mobile, email: String
    let fileURL: String
    let userTye: String

    enum CodingKeys: String, CodingKey {
        case id, name, designation, telephone, mobile, email
        case fileURL = "file_url"
        case userTye = "user_tye"
    }

    init(id: String, name: String, designation: String, telephone: String, mobile: String, email: String, fileURL: String, userTye: String) {
        self.id = id
        self.name = name
        self.designation = designation
        self.telephone = telephone
        self.mobile = mobile
        self.email = email
        self.fileURL = fileURL
        self.userTye = userTye
    }
}
