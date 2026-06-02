//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 10/07/23.
//

import Foundation

// MARK: - ModelBaseDepartment
class ModelBaseDepartment: Codable {
    let data: [DepartmentList]
    let statusMsg: String?
    let statusCode: Int?
    
    enum CodingKeys: String, CodingKey {
        case data
        case statusMsg = "status_msg"
        case statusCode = "status_code"
    }
    
    init(data: [DepartmentList], statusMsg: String, statusCode: Int) {
        self.data = data
        self.statusMsg = statusMsg
        self.statusCode = statusCode
    }
}

// MARK: - Datum
class DepartmentList: Codable {
    let id, title: String?

    init(id: String, title: String) {
        self.id = id
        self.title = title
    }
}

// MARK: - ModelBaseDepartment
class ModelBase: Codable {
    let statusCode, statusDesc: String

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case statusDesc = "status_desc"
    }

    init(statusCode: String, statusDesc: String) {
        self.statusCode = statusCode
        self.statusDesc = statusDesc
    }
}
