//
//  ClientReportRequest.swift
//  UpRize
//
//  Created by Vinay Patel on 18/07/22.
//  Copyright © 2022 Vtech Inc. All rights reserved.
//

import Foundation

class AboutUsRequest: Requests {
    
    static func getAboutUsRequest(with requestBody : [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.getAboutUsEndPoint(requestBody: requestBody)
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
