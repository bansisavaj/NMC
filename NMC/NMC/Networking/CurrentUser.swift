//
//  CurrentUser.swift
//  UpRize
//
//  Created by Vishal_Malvi on 15/02/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import Foundation
import SwiftyJSON
import UIKit

public enum ProfileType : String {
    case client    = "client"
    case candidate = "candidate"
    case none      = "none"
}
public class CurrentUser: NSObject {
    
    struct Keys {
        static let firstLastName        = "firstLastName"
        static let mobileNumber         = "mobileNumber"
        static let userToken            = "userToken"
        static let userEmail            = "userEmail"
        static let profilePicUrl        = "profilePicUrl"
        static let zipPostalCode        = "zipPostalCode"
        static let profile              = "profile"
        static let citiesData           = "citiesData"
        static let statesData           = "statesData"
        static let countryData          = "countryData"
        static let fcmToken             = "fcmToken"
        static let id = "id"
        static let isLoggedIn           = "isLoggedIn"
        static let loginResponse           = "loginResponse"
        static let Languages           = "Languages"
        static let city           = "city"
        static let NewsCategory           = "NewsCategory"
        static let EventCategory           = "EventCategory"
        static let selectedCategoryEventID            = "selectedCategoryEventID"
        static let selectedCategoryNewsID            = "selectedCategoryNewsID"
        static let selectedLaungageID            = "selectedCategoryNewsID"
        static let selectedCityID            = "selectedCategoryNewsID"
        static let countryCode            = "countryCode"
        
        static var userDefaults: [String] {
            return [Keys.firstLastName, Keys.mobileNumber, Keys.userToken, Keys.userEmail, Keys.profilePicUrl, Keys.profile, Keys.citiesData , Keys.statesData, Keys.countryData, Keys.id, Keys.zipPostalCode, Keys.fcmToken, Keys.isLoggedIn,Keys.loginResponse,Keys.Languages, Keys.city, Keys.NewsCategory , Keys.EventCategory,Keys.selectedCategoryEventID,Keys.selectedCategoryNewsID,Keys.selectedLaungageID,Keys.selectedCityID,Keys.countryCode]
        }

    }
    
    
    static let defaults = UserDefaults.standard
    
    // MARK: - Getters -
    
    public static var selectedCategoryEventID: String {
        return UserDefaults.standard.string(forKey: "selectedCategoryEventID") ?? ""//defaults.string(forKey: Keys.selectedCategoryEventID) ?? ""
    }//selectedCountryCode
    
    public static var selectedCountryCode: String {
        return UserDefaults.standard.string(forKey: "selectedCountryCode") ?? ""//defaults.string(forKey: Keys.selectedCategoryEventID) ?? ""
    }//
    
    public static var selectedCategoryNewsID: String {
        return UserDefaults.standard.string(forKey: "selectedCategoryNewsID") ?? ""//defaults.string(forKey: Keys.selectedCategoryNewsID) ?? ""
    }
    
    public static var selectedLaungageID: String {
        return UserDefaults.standard.string(forKey: Keys.selectedLaungageID) ?? "1"//defaults.string(forKey: Keys.selectedLaungageID) ?? ""
    }
    
    public static var selectedCityID: String {
        return UserDefaults.standard.string(forKey: "selectedCityID") ?? ""//defaults.string(forKey: Keys.selectedCityID) ?? ""
    }
    
    public static var firstLastName: String {
        return defaults.string(forKey: Keys.firstLastName) ?? ""
    }
    
    public static var id: String {
        return defaults.string(forKey: Keys.id) ?? ""
    }
    
    public static var mobileNumber: String {
        return defaults.string(forKey: Keys.mobileNumber) ?? ""
    }
    
    public static var userToken: String {
        return defaults.string(forKey: Keys.userToken) ?? ""
    }
    
    public static var userEmail: String {
        return defaults.string(forKey: Keys.userEmail) ?? ""
    }
    
    public static var profilePicUrl: String {
        return defaults.string(forKey: Keys.profilePicUrl) ?? ""
    }
    
    public static var isLoggedIn: Bool {
        return defaults.bool(forKey: Keys.isLoggedIn)
    }
    
    public static var zipPostalCode: String {
        return defaults.string(forKey: Keys.zipPostalCode) ?? ""
    }
    
    public static var statesData : Data? {
        return defaults.data(forKey: Keys.statesData)
    }
    
    public static var countryData : Data? {
        return defaults.data(forKey: Keys.countryData)
    }
    
    public static var citiesData : Data? {
        return defaults.data(forKey: Keys.citiesData)
    }
    
    public static var fcmToken : String? {
        return defaults.string(forKey: Keys.fcmToken)
    }
    
    static var loginData : ModelLogin? {
        guard let data = defaults.data(forKey: Keys.loginResponse) else { return nil}
        let modelData = try! JSONDecoder().decode(ModelLogin.self, from: data)
        return modelData
    }
//
//    static var Languages : [LanguagesModel]? {
//        guard let data = defaults.data(forKey: Keys.Languages) else { return nil}
//        let modelData = try! JSONDecoder().decode([LanguagesModel].self, from: data)
//        return modelData
//    }
//
//    static var city : [LanguagesModel]? {
//        guard let data = defaults.data(forKey: Keys.city) else { return nil}
//        let modelData = try! JSONDecoder().decode([LanguagesModel].self, from: data)
//        return modelData
//    }
//
//    static var countryCode : [LanguagesModel]? {
//        guard let data = defaults.data(forKey: Keys.countryCode) else { return nil}
//        let modelData = try! JSONDecoder().decode([LanguagesModel].self, from: data)
//        return modelData
//    }
//
//    static var NewsCategory : [LanguagesModel]? {
//        guard let data = defaults.data(forKey: Keys.NewsCategory) else { return nil}
//        let modelData = try! JSONDecoder().decode([LanguagesModel].self, from: data)
//        return modelData
//    }
//
//    static var EventCategory : [LanguagesModel]? {
//        guard let data = defaults.data(forKey: Keys.EventCategory) else { return nil}
//        let modelData = try! JSONDecoder().decode([LanguagesModel].self, from: data)
//        return modelData
//    }
    
    
    // MARK: - Setters -
    
    static func setselectedCategoryEventIDe(_ id: String) {
//        defaults.removeObject(forKey: Keys.selectedCategoryEventID)
//        defaults.setValue(id, forKey: Keys.selectedCategoryEventID)
        UserDefaults.standard.set(id, forKey: "selectedCategoryEventID")
    }
    
    static func setselectedCategoryNewsID(_ id: String) {
//        defaults.removeObject(forKey: Keys.selectedCategoryNewsID)
//        defaults.setValue(id, forKey: Keys.selectedCategoryNewsID)
//        defaults.synchronize()
        UserDefaults.standard.set(id, forKey: "selectedCategoryNewsID")
    }
    
    static func setselectedLaungageID(_ id: String) {
//        defaults.removeObject(forKey: Keys.selectedLaungageID)
//        defaults.setValue(id, forKey: Keys.selectedLaungageID)
//        defaults.synchronize()
        UserDefaults.standard.set(id, forKey: Keys.selectedLaungageID)
    }
    
    static func setselectedCityID(_ id: String) {
//        defaults.removeObject(forKey: Keys.selectedCityID)
//        defaults.setValue(id, forKey: Keys.selectedCityID)
//        defaults.synchronize()
        UserDefaults.standard.set(id, forKey: "selectedCityID")
    }
    
    static func setselectedCountryCode(_ id: String) {
        //        defaults.removeObject(forKey: Keys.selectedCityID)
        //        defaults.setValue(id, forKey: Keys.selectedCityID)
        //        defaults.synchronize()
        UserDefaults.standard.set(id, forKey: "selectedCountryCode")
    }
    
    static func setUserFirstLastName(_ firstName: String?) {
        defaults.set(firstName, forKey: Keys.firstLastName)
        defaults.synchronize()
    }
    
    static func userID(_ id: String) {
        defaults.set(id, forKey: Keys.id)
        defaults.synchronize()
    }
    
    static func setUserLogin(_ status: Bool) {
        defaults.set(status, forKey: Keys.isLoggedIn)
        defaults.synchronize()
    }
    
    static func setUserToken(_ accessToken: String) {
        defaults.set(accessToken, forKey: Keys.userToken)
        defaults.synchronize()
    }
    
    static func setEmail(_ email: String) {
        defaults.set(email, forKey: Keys.userEmail)
        defaults.synchronize()
    }
    
    static func setProfilePicUrl(_ profilePic: String) {
        defaults.set(profilePic, forKey: Keys.profilePicUrl)
        defaults.synchronize()
    }
    
    static func setMobileNumber(_ mobileNumber: String) {
        defaults.set(mobileNumber, forKey: Keys.mobileNumber)
        defaults.synchronize()
    }
    
    static func setzipPostalCode(_ zipPostalCode : String) {
           defaults.set(zipPostalCode, forKey: Keys.zipPostalCode)
           defaults.synchronize()
    }
    
    static func setfcmToken(_ fcmToken : String?) {
        defaults.set(fcmToken, forKey: Keys.fcmToken)
        defaults.synchronize()
    }
    
    static func setStatesData(_ statesData: Data?) {
        defaults.removeObject(forKey: Keys.statesData)
        defaults.set(statesData, forKey: Keys.statesData)
        defaults.synchronize()
    }
    
    static func setCountryData(_ countryData: Data?) {
        defaults.removeObject(forKey: Keys.countryData)
        defaults.set(countryData, forKey: Keys.countryData)
        defaults.synchronize()
    }
    
    static func setCitiesData(_ citiesData: Data?) {
        defaults.removeObject(forKey: Keys.citiesData)
        defaults.set(citiesData, forKey: Keys.citiesData)
        defaults.synchronize()
    }
    
    static func setLoginData(_ reactionData: ModelLogin) {
        defaults.removeObject(forKey: Keys.loginResponse)
        let dataArr = try! JSONEncoder().encode(reactionData)
        defaults.set(dataArr, forKey: Keys.loginResponse)
        defaults.synchronize()
    }
//    static func setLanguageData(_ reactionData: [LanguagesModel]) {
//        defaults.removeObject(forKey: Keys.Languages)
//        let dataArr = try! JSONEncoder().encode(reactionData)
//        defaults.set(dataArr, forKey: Keys.Languages)
//        defaults.synchronize()
//    }
//
//    static func setCityForHomeData(_ reactionData: [LanguagesModel]) {
//        defaults.removeObject(forKey: Keys.city)
//        let dataArr = try! JSONEncoder().encode(reactionData)
//        defaults.set(dataArr, forKey: Keys.city)
//        defaults.synchronize()
//    }
//
//    static func setNewsCategory(_ reactionData: [LanguagesModel]) {
//        defaults.removeObject(forKey: Keys.NewsCategory)
//        let dataArr = try! JSONEncoder().encode(reactionData)
//        defaults.set(dataArr, forKey: Keys.NewsCategory)
//        defaults.synchronize()
//    }
//
//    static func setEventCategory(_ reactionData: [LanguagesModel]) {
//        defaults.removeObject(forKey: Keys.NewsCategory)
//        let dataArr = try! JSONEncoder().encode(reactionData)
//        defaults.set(dataArr, forKey: Keys.EventCategory)
//        defaults.synchronize()
//    }
//
//    static func setCountryCode(_ reactionData: [LanguagesModel]) {
//        defaults.removeObject(forKey: Keys.countryCode)
//        let dataArr = try! JSONEncoder().encode(reactionData)
//        defaults.set(dataArr, forKey: Keys.countryCode)
//        defaults.synchronize()
//    }
    
    
    //Helper Method
    public static func cleanup() {
        Keys.userDefaults.forEach({ defaults.removeObject(forKey: $0) })
        defaults.synchronize()
    }
}
