//
//  constantApiCall.swift
//  UpRize
//
//  Created by vTech App Team on 1/29/20.
//  Copyright © 2020 Vtech Inc. All rights reserved.
//

import Foundation
class ConstantBaseUrl {
    static let shared = ConstantBaseUrl()
    let baseUrl = "https://www.nmcnagpur.gov.in/grievance/api/"//"http://egovmars.in/csms/api/"
    let url     = URL(string: "https://www.nmcnagpur.gov.in/grievance/api/")
}
