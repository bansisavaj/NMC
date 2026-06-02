//
//  FeedbackPendingGrievancesModel.swift
//  NMC
//
//  Created by bansi savaj on 23/08/23.
//

import Foundation

class FeedbackPendingGrievancesRequests: Requests {
    static func getFeedbackPendingGrievancesRequest(with requestBody : [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.getFeedbackPendingGrievancesEndPoint(requestBody: requestBody)
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            Utilities.hideProgress()
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestArrayResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    static func getFeedbackSubOptionGrievancesRequest(with requestBody : [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.getFeedbackSubOptionGrievancesEndPoint(requestBody: requestBody)
        Utilities.hideProgress()
        NetworkHTTPClient.performRequest(endPoint) { (requestResult) in
            switch requestResult {
            case let .success(data):
                return completionHandler(valueRequestArrayResponse(from: data))
            case let .failure(error):
                return completionHandler(.failure(error))
            }
        }
    }
    static func getFeedbackSubmitGrievancesRequest(with requestBody : [String:Any],completionHandler: @escaping RequestCompletion) {
        let endPoint = APIRequests.getFeedbackSubmitGrievancesEndPoint(requestBody: requestBody)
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
