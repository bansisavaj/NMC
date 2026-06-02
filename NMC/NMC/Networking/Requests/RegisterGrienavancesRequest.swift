//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 12/07/23.
//

import Foundation
import UIKit

class RegisterGrienavancesRequest: Requests {
    
    static func getCategoryList(param: [String:Any],completionHandler: @escaping RequestCompletion) {
        
        let endPoint = APIRequests.getCategoryListEndPoint(requestBody: param)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    static func getSubCategoryList(param: [String:Any],completionHandler: @escaping RequestCompletion) {

        let endPoint = APIRequests.getSubCategoryListEndPoint(requestBody: param)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }

    static func getComplainTypeyList(param: [String:Any],completionHandler: @escaping RequestCompletion) {

        let endPoint = APIRequests.getComplainTypeListEndPoint(requestBody: param)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
                case let .success(data):
                    return completionHandler(valueRequestResponse(from: data))
                case let .failure(error):
                    return completionHandler(.failure(error))
            }
        }
    }

    static func getRegisterUser(param: [String:Any], image: UIImage, completionHandler: @escaping RequestCompletion) {

        let endPoint = APIRequests.getRegisterUserEndPoint(requestBody: param)
        NetworkHTTPClient.profileUploadFile(endPoint, image: image) { requestResult, _  in
//            switch requestResult {
//            case let .success(data):
//                return completionHandler(valueRequestResponse(from: data))
//            case let .failure(error):
//                return completionHandler(.failure(error))
//            }
            if let result = requestResult {
                return completionHandler(valueRequestResponse(from: result))
            } else {
//                return completionHandler(.failure(error))
            }
        }
    }
}
