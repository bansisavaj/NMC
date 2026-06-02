//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 07/07/23.
//

import Foundation

// MARK: - ModelBaseNotification
class ModelBaseNotification: Codable {
    let statusCode: Int
    let message: String
    let data: [NotificationData]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message, data
    }

    init(statusCode: Int, message: String, data: [NotificationData]) {
        self.statusCode = statusCode
        self.message = message
        self.data = data
    }
}

// MARK: - Datum
class NotificationData: Codable {
    let id, title, message, date: String
    let time: String

    init(id: String, title: String, message: String, date: String, time: String) {
        self.id = id
        self.title = title
        self.message = message
        self.date = date
        self.time = time
    }
}
