//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 08/07/23.
//

import Foundation

// MARK: - ModelBaseNewsDetails
class ModelBaseNewsDetails: Codable {
    let data: NewsDetails
        let message: String
        let statusCode: Int

        enum CodingKeys: String, CodingKey {
            case data, message
            case statusCode = "status_code"
        }

        init(data: NewsDetails, message: String, statusCode: Int) {
            self.data = data
            self.message = message
            self.statusCode = statusCode
        }
}

// MARK: - Datum
class NewsDetails: Codable {
    let fileURL: String
        let editionDesc, editionDate, contentNo, description: String

        enum CodingKeys: String, CodingKey {
            case fileURL = "file_url"
            case editionDesc = "edition_desc"
            case editionDate = "edition_date"
            case contentNo = "content_no"
            case description
        }

        init(fileURL: String, editionDesc: String, editionDate: String, contentNo: String, description: String) {
            self.fileURL = fileURL
            self.editionDesc = editionDesc
            self.editionDate = editionDate
            self.contentNo = contentNo
            self.description = description
        }
}
