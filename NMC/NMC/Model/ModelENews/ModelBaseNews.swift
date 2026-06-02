//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 08/07/23.
//

import Foundation

// MARK: - ModelBaseNews
class ModelBaseNews: Codable {
    let statusCode: Int
    let message: String
    let data: [NewsData]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message, data
    }

    init(statusCode: Int, message: String, data: [NewsData]) {
        self.statusCode = statusCode
        self.message = message
        self.data = data
    }
}

// MARK: - Datum
class NewsData: Codable {
    let sno: Int
    let contentNo, editionDate: String
    let description: String?
    let fileURL: String
    let editionDesc: String

    enum CodingKeys: String, CodingKey {
        case sno
        case contentNo = "content_no"
        case editionDate = "edition_date"
        case description
        case fileURL = "file_url"
        case editionDesc = "edition_desc"
    }

    init(sno: Int, contentNo: String, editionDate: String, description: String, fileURL: String, editionDesc: String) {
        self.sno = sno
        self.contentNo = contentNo
        self.editionDate = editionDate
        self.description = description
        self.fileURL = fileURL
        self.editionDesc = editionDesc
    }
}
