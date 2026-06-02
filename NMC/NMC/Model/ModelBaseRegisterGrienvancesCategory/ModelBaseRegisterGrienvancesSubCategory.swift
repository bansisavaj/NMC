//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 12/07/23.
//

import Foundation

// MARK: - ModelBaseRegisterGrienvancesSubCategory
class ModelBaseRegisterGrienvancesSubCategory: Codable {
    let statusCode: Int
    let message, categoryName, categoryID: String
    let data: [RegisterGrienvancesSubCategory]

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message
        case categoryName = "category_name"
        case categoryID = "category_id"
        case data
    }

    init(statusCode: Int, message: String, categoryName: String, categoryID: String, data: [RegisterGrienvancesSubCategory]) {
        self.statusCode = statusCode
        self.message = message
        self.categoryName = categoryName
        self.categoryID = categoryID
        self.data = data
    }
}

// MARK: - RegisterGrienvancesSubCategory
class RegisterGrienvancesSubCategory: Codable {
    let sno: Int?
    let subCatID, catID, subDesc: String?

    enum CodingKeys: String, CodingKey {
        case sno
        case subCatID = "sub_cat_id"
        case catID = "cat_id"
        case subDesc = "sub_desc"
    }

    init(sno: Int, subCatID: String, catID: String, subDesc: String) {
        self.sno = sno
        self.subCatID = subCatID
        self.catID = catID
        self.subDesc = subDesc
    }
}


