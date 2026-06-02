//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 23/08/23.
//

import Foundation

// MARK: - FeedbackSubOptionsModel
struct FeedbackSubOptionsModel: Codable {
    let subOptionID, description: String

    enum CodingKeys: String, CodingKey {
        case subOptionID = "sub_option_id"
        case description
    }
}
