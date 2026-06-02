//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 07/07/23.
//

import Foundation

//// MARK: - ModelBaseAdministrativeWing
//class ModelBaseAdministrativeWing: Codable {
//    let statusCode: Int
//    let statusMsg: String
//    let data: [AdministrativeWingData]
//
//    enum CodingKeys: String, CodingKey {
//        case statusCode = "status_code"
//        case statusMsg = "status_msg"
//        case data
//    }
//
//    init(statusCode: Int, statusMsg: String, data: [AdministrativeWingData]) {
//        self.statusCode = statusCode
//        self.statusMsg = statusMsg
//        self.data = data
//    }
//}
//
//// MARK: - Datum
//class AdministrativeWingData: Codable {
//    let id, name, designation, telephone: String
//    let mobile, email: String
//    let fileURL: String
//    let userTye: String
//
//    enum CodingKeys: String, CodingKey {
//        case id, name, designation, telephone, mobile, email
//        case fileURL = "file_url"
//        case userTye = "user_tye"
//    }
//
//    init(id: String, name: String, designation: String, telephone: String, mobile: String, email: String, fileURL: String, userTye: String) {
//        self.id = id
//        self.name = name
//        self.designation = designation
//        self.telephone = telephone
//        self.mobile = mobile
//        self.email = email
//        self.fileURL = fileURL
//        self.userTye = userTye
//    }
//}
// MARK: - ModelBaseAdministrativeWing
class ModelBaseAdministrativeWing: Codable {
    let statusCode: Int
    let statusMsg: String
    let data: [AdministrativeWingData]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusMsg = "status_msg"
        case data
    }

    init(statusCode: Int, statusMsg: String, data: [AdministrativeWingData]) {
        self.statusCode = statusCode
        self.statusMsg = statusMsg
        self.data = data
    }
}

// MARK: - Datum
class AdministrativeWingData: Codable {
    let id, title: String
    let iconURL: String

    enum CodingKeys: String, CodingKey {
        case id, title
        case iconURL = "icon_url"
    }

    init(id: String, title: String, iconURL: String) {
        self.id = id
        self.title = title
        self.iconURL = iconURL
    }
}
