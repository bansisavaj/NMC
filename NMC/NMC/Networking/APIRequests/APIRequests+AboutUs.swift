//
//  APIRequests+Funds.swift
//  UpRize
//
//  Created by Vishal_Malvi on 02/04/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//


import Alamofire

extension APIRequests {
    
    static func getNewsEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "news/allNews",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func getNewsByIDEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "news/news_by_id",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func getNewsCategoryEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "common/newsCategories",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func getNewsCitysEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "common/cities",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    
    static func getLaungagesEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "common/languages",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func getAllReactionEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "news/newsReaction",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func saveUnsaveNewsEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "news/saveNews",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func getSavedNewsEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "news/getSavedNews",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func addReactionEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "news/addUserReaction",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func getAboutUsEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.get,
                        baseURL: API.BaseUrl.toURL(),
                        path: "about_municipality.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    
    static func getFeedbackPendingGrievancesEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "feedback_pending_grievances_mobile.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }

    static func getFeedbackSubOptionGrievancesEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "feedback_sub_options.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
    static func getFeedbackSubmitGrievancesEndPoint(requestBody : [String:Any]) -> Endpoint {
        return Endpoint(.post,
                        baseURL: API.BaseUrl.toURL(),
                        path: "ratings_mobile.php",
                        params: requestBody,
                        encoding: URLEncoding.default,
                        useSharedHeaders: true)
    }
}
