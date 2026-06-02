//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import Foundation

// MARK: - ModelBaseZoneList
class ModelBaseZoneList: Codable {
    let statusCode: Int
    let statusMsg: String
    let data: [ZoneData]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusMsg = "status_msg"
        case data
    }

    init(statusCode: Int, statusMsg: String, data: [ZoneData]) {
        self.statusCode = statusCode
        self.statusMsg = statusMsg
        self.data = data
    }
}

// MARK: - Datum
class ZoneData: Codable {
    let zoneID, zoneName: String

    enum CodingKeys: String, CodingKey {
        case zoneID = "zone_id"
        case zoneName = "zone_name"
    }

    init(zoneID: String, zoneName: String) {
        self.zoneID = zoneID
        self.zoneName = zoneName
    }
}

// MARK: - ModelBaseZoneDetails
class ModelBaseZoneDetails: Codable {
    let statusCode: Int
    let statusMsg: String
    let data: ZoneDetails

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusMsg = "status_msg"
        case data
    }

    init(statusCode: Int, statusMsg: String, data: ZoneDetails) {
        self.statusCode = statusCode
        self.statusMsg = statusMsg
        self.data = data
    }
}

// MARK: - DataClass
class ZoneDetails: Codable {
    let id, wardName, wardAddress: String
    let wardLink: String

    enum CodingKeys: String, CodingKey {
        case id
        case wardName = "ward_name"
        case wardAddress = "ward_address"
        case wardLink = "ward_link"
    }

    init(id: String, wardName: String, wardAddress: String, wardLink: String) {
        self.id = id
        self.wardName = wardName
        self.wardAddress = wardAddress
        self.wardLink = wardLink
    }
}
