//
//  ModelAboutUs.swift
//  NMC
//
//  Created by bansi savaj on 07/07/23.
//
import Foundation

// MARK: - ModelBaseAboutUs
class ModelBaseAboutUs: Codable {
    let statusCode: Int
    let message, institutionalStructure, administrativeStructure: String

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message
        case institutionalStructure = "institutional_structure"
        case administrativeStructure = "administrative_structure"
    }

    init(statusCode: Int, message: String, institutionalStructure: String, administrativeStructure: String) {
        self.statusCode = statusCode
        self.message = message
        self.institutionalStructure = institutionalStructure
        self.administrativeStructure = administrativeStructure
    }
}
