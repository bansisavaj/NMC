//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 23/08/23.
//

import Foundation

// MARK: - FeedbackPendingGrievancesModelElement
struct FeedbackPendingGrievancesModelElement: Codable {
    let sno: Int
    let grievanceID, address, compDesc, dateRegd: String
    let grievanceStatusDesc: String
    let fileURL: String
    let subject: String
    let ratingNo, commentDesc: String?

    enum CodingKeys: String, CodingKey {
        case sno
        case grievanceID = "grievance_id"
        case address
        case compDesc = "comp_desc"
        case dateRegd = "date_regd"
        case grievanceStatusDesc = "grievance_status_desc"
        case fileURL = "file_url"
        case subject
        case ratingNo = "rating_no"
        case commentDesc = "comment_desc"
    }
}
