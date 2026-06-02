//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Foundation

// MARK: - ModelBaseCheckStatus
class ModelBaseCheckStatus: Codable {
    let data: [CheckStatusData]

    init(data: [CheckStatusData]) {
        self.data = data
    }
}

// MARK: - Datum
class CheckStatusData: Codable {
    let grievanceID, address, compDesc, dateRegd: String
    let grievanceStatusDesc, fileURL, subject: String

    enum CodingKeys: String, CodingKey {
        case grievanceID = "grievance_id"
        case address
        case compDesc = "comp_desc"
        case dateRegd = "date_regd"
        case grievanceStatusDesc = "grievance_status_desc"
        case fileURL = "file_url"
        case subject
    }

    init(grievanceID: String, address: String, compDesc: String, dateRegd: String, grievanceStatusDesc: String, fileURL: String, subject: String) {
        self.grievanceID = grievanceID
        self.address = address
        self.compDesc = compDesc
        self.dateRegd = dateRegd
        self.grievanceStatusDesc = grievanceStatusDesc
        self.fileURL = fileURL
        self.subject = subject
    }
}
