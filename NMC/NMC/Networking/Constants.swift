//
//  Constants.swift
//  UpRize
//
//  Created by Vishal_Malvi on 16/02/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import Foundation
import UIKit

struct API {
    static let BaseUrl = ConstantBaseUrl.shared.baseUrl
}

var PLACEHOLDERIMAGELOGO = UIImage(named: "Logo_OurCity")!
var PLACEHOLDERIMAGE = UIImage(named: "placeholder")!

struct Params {
    
//    static let return = "return"
    static let url = "url"
    static let msg = "message"
    static let mobile = "mobile"
    static let otp = "otp"
    static let is_exist = "is_exist"
    static let email = "email"
    static let fullname = "fullname"
    static let apiKey = "api_key"
    static let userId = "user_id"
    
    static let id = "id"
    static let vendorName = "vendor_name"
    static let couponCode = "coupon_code"
    static let banner = "banner"
    static let startdate = "startdate"
    static let enddate = "enddate"
    static let created = "created"
    static let list = "list"
    
    static let category_id = "category_id"
    static let city_id = "city_id"
    static let language_id = "language_id"
    static let title = "title"
    static let description = "description"
    static let media_type = "media_type"
    static let media_url = "media_url"
    static let is_paid = "is_paid"
    static let amount = "amount"
    static let is_hidden = "is_hidden"
    static let cids = "cids"
    static let category_name = "category_name"
    static let language_name = "language_name"
    static let city_name = "city_name"
    static let updated = "updated"
    static let reaction_id = "reaction_id"
    static let reaction_name = "reaction_name"
    static let reaction_icon = "reaction_icon"
    static let saved = "saved"
    static let total_reactions = "total_reactions"
    static let date = "date"
    
    static let shortname = "shortname"
    static let icon = "icon"
    static let name = "name"
    
    static let emailid = "emailid"
    static let password = "password"
    static let address = "address"
    static let country = "country"
    static let state = "state"
    static let city = "city"
    static let pincode = "pincode"
    static let profile_pic = "profile_pic"
    static let is_suspended = "is_suspended"
    static let package_id = "package_id"
    static let package_expired_on = "package_expired_on"
    static let country_name = "country_name"
    static let state_name = "state_name"
    
    static let isSave = "is_save"
    static let news_id = "news_id"
    static let event_id = "event_id"
    
    
    static var package_name = "package_name"
    static var package_price = "package_price"
    static var duration = "duration"
    static var package_description = "package_description"
    static var country_id = "country_id"
    static var state_id = "state_id"
}

