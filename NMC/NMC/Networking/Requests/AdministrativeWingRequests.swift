//
//  JobPostRequests.swift
//  UpRize
//
//  Created by Vishal_Malvi on 13/10/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import UIKit

class AdministrativeWingRequests: Requests {

    static func getAdministrativeWingRequest(parm:[String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.getAdministrativeWingEndPoint(requestBody: parm)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    
    static func getAdministrativeWingDetailsRequest(parm:[String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.getAdministrativeDetailsWingEndPoint(requestBody: parm)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    
}
