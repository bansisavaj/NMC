//
//  Requests.swift
//  UpRize
//
//  Created by Vishal_Malvi on 12/02/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import Foundation
class Requests {
    
    static func messageStringRequestResult(from data: Any) -> RequestStringResult {
        let json = data as? [String : Any] ?? [:]
        guard let messasge = json["message"] as? String else {
            return .failure(.jsonDeserialization)
        }
        return .success(messasge)
    }
    
    static func dataRequestResult(from data: Any) -> RequestResult {
        let json = data as? [String : Any] ?? [:]
        guard let data = json["data"] else {
            return .failure(.jsonDeserialization)
        }
        return .success(data)
    }
    
    static func valueRequestResult(from data: Any) -> RequestResult {
        let json = data as? [String : Any] ?? [:]
        guard let data = json["result"] else {
            return .failure(.jsonDeserialization)
        }
        return .success(data)
    }
    
    static func valueRequestResponse(from data: Any) -> RequestResult {
        guard let json = data as? [String : Any] else {
            return .failure(.jsonDeserialization)
        }
        return .success(json)
    }
    
    static func valueRequestArrayResponse(from data: Any) -> RequestResult {
        guard let json = data as? [[String : Any]] else {
            return .failure(.jsonDeserialization)
        }
        return .success(json)
    }
    
    static func tokenStringRequestResult(from data: Any) -> RequestStringResult {
        let json = data as? [String : Any] ?? [:]
        guard let token = json["data"] as? String else {
            return .failure(.jsonDeserialization)
        }
        return .success(token)
    }
        
    static func zipcodeValidationRequestResult(from data: Any) -> GenericRequestResult {
        let json = data as? [String : Any] ?? [:]
        if let country = json["country"] as? String {
            if country.contains("US") {
                return .success(true)
            } else {
                return .success(false)
            }
        } else if let error = json["error"] as? String,
            error.contains("Zip Code not found!") {
            return .success(false)
        }
        return .failure(.jsonDeserialization)
    }
    

}
