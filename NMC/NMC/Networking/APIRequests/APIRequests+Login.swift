//
//  APIRequests+Funds.swift
//  UpRize
//
//  Created by Vishal_Malvi on 02/04/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//


import Alamofire

extension APIRequests {
    
    static func generateOTPEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "login_otp.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: false)
    }
    
    static func getCountryCodeEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "common/getCountryCodes",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: false)
    }
    
    static func verifyOTPEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "nmc_verify_otp.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: false)
    }
    
    static func registerUserCompEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "login/submitRegister",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: false)
    }
    static func registerUserEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "register_user.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: false)
    }

}
