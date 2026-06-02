//
//  Endpoint.swift
//  UpRize
//
//  Created by Vishal_Malvi on 15/02/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import Foundation
import Alamofire

struct Endpoint {
    private let baseURL: String
    
    private let path: String
    
    private let version: String?
    
    var url: String {
        if let version = version {
            return "\(baseURL)\(version)\(path)"
        } else {
            return "\(baseURL)\(path)"
        }
    }
    
    let method: HTTPMethod
    
    let params: Parameters?
    
    let httpData: Data?
    
    let encoding: ParameterEncoding
    
    let headers: HTTPHeaders?
    
    /// Dictionary containing the name of the body part as Key, and the Data to attach as value
    var multipartForm: [String : Data]?
    
    init(_ method: HTTPMethod,
         baseURL: URL = ConstantBaseUrl.shared.url!,
         path: String,
         version: String? = nil,
         params: Parameters? = nil,
         arrayParameters: [Any]? = nil,
         encoding: ParameterEncoding = URLEncoding.queryString,
         headers: HTTPHeaders? = nil,
         useSharedHeaders: Bool = true) {
        self.baseURL = baseURL.absoluteString
        self.method = method
        self.path = path
        self.version = version
        self.encoding = encoding
        self.params = params
        if let arrayParameters = arrayParameters {
            self.httpData = try? JSONSerialization.data(withJSONObject: arrayParameters, options: .init())
        } else {
            self.httpData = nil
        }
        self.headers = headers//useSharedHeaders ? Endpoint.combinedHeaders(headers) : headers
    }
    
    private static func combinedHeaders(_ headers: HTTPHeaders?) -> HTTPHeaders {
        var resultedHeaders = APIRequests.sharedHeaders
        headers?.forEach { key, value in
            resultedHeaders[key] = value
        }
        return resultedHeaders
    }
}
