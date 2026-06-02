import Alamofire

public struct APIRequests {
    public static var sharedHeaders : HTTPHeaders {
        let accessToken = CurrentUser.userToken 
        var headers = HTTPHeaders()
        headers["api_key"] = accessToken
        return headers
    }
}
