//
//  ModelLogin.swift
//  NMC
//
//  Created by bansi savaj on 07/08/23.
//

import Foundation

// MARK: - LoginModel
struct ModelLogin: Codable {
    let statusCode: Int
    let id, userID, userType, ulbid: String
    let otp, emailotp, otpStatus, loginStatus: Int
    let userEmail, userName, message, version: String

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case id
        case userID = "user_id"
        case userType = "user_type"
        case ulbid, otp, emailotp
        case otpStatus = "otp_status"
        case loginStatus = "login_status"
        case userEmail = "user_email"
        case userName = "user_name"
        case message, version
    }
}
