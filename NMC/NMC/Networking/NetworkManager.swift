
import Foundation
import Alamofire

typealias RequestResult = Swift.Result<Any, URError>
typealias RequestCompletion = (RequestResult) -> Void
typealias RequestStringResult = Swift.Result<String, URError>
typealias RequestStringCompletion = (RequestStringResult) -> Void
typealias RequestDataResult = Swift.Result<Data, URError>
typealias RequestDataCompletion = (RequestDataResult) -> Void
public typealias GenericRequestResult = Swift.Result<Bool, URError>
public typealias GenericCompletion = (GenericRequestResult) -> Void


struct NetworkHTTPClient {
    private static let alamofireManager = SessionManager.default
//    static var lastEndPoint  = APIRequests.registerEndpoint(requestBody: [String : Any]())
//    static var lastCompletion : RequestCompletion?
    
    internal static func performRequest(_ endpoint: Endpoint,
                                        printResponse print: Bool = true,
                                        completionHandler: @escaping RequestCompletion) {
       
//        NetworkHTTPClient.lastEndPoint = endpoint
//        NetworkHTTPClient.lastCompletion = completionHandler
        if NetworkConnectivityManager.sharedInstance.reachability.connection != .unavailable {
            let _ = NetworkHTTPClient.performAlamofireRequest(endpoint, printResponse: print, completionHandler: completionHandler)
        } else {
//            APPDELEGATE.presentNoInternetPopupVC()
        }
    }
    static func profileUploadFile(_ endpoint: Endpoint, image: UIImage, completionHandler:@escaping ((Any? , Error?) -> Void)) {
        
        do {
//            let header: HTTPHeaders = ["user_token": CurrentUser.userToken]
            var urlRequest = try URLRequest(url: endpoint.url, method: endpoint.method, headers: endpoint.headers)
            urlRequest.timeoutInterval = 120
            
            if let params = endpoint.params {
                do {
                    urlRequest = try endpoint.encoding.encode(urlRequest, with: params)
                } catch {
                    // Handle encoding error
                    print("Encoding error: \(error)")
                    completionHandler(nil, nil)
                }
            } else if let httpBody = endpoint.httpData {
                urlRequest.httpBody = httpBody
                urlRequest.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
                urlRequest.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Accept")
            }

            alamofireManager.upload(multipartFormData: { multipartFormData in
                if let imageData = image.jpegData(compressionQuality: 0.5) {
                    multipartFormData.append(imageData, withName: "image", fileName: "image.jpg", mimeType: "image/jpeg")
                }
                if let params = endpoint.params {
                    for (key, value) in params {
                        if let data = "\(value)".data(using: .utf8) {
                            multipartFormData.append(data, withName: key)
                        }
                    }
                }
            }, with: urlRequest) { encodingResult in
                switch encodingResult {
                case .success(let uploadRequest, _, _):
                    // Handle successful encoding
                    // You can print or process the uploadRequest if needed
                    uploadRequest.response { response in
                        // Handle response
                        if let error = response.error {
                            // Handle request error
                            print("Request error: \(error)")
                        } else if let data = response.data {
                            let responseString = String(data: data, encoding: .utf8)
                            print("Response: \(responseString ?? "")")
                            
                            
                            if let jsonDictionary = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                                completionHandler(jsonDictionary, nil)

                            }

                        }
                    }
                case .failure(let error):
                    // Handle encoding error
                    print("Encoding error: \(error)")
                }
            }

        } catch let err {
            print(err.localizedDescription)
        }
    }

    internal static func performRequest(_ endpoint: Endpoint,
                                        image: UIImage,
                                        printResponse print: Bool = true,
                                        completionHandler: @escaping RequestCompletion) {
       
//        NetworkHTTPClient.lastEndPoint = endpoint
//        NetworkHTTPClient.lastCompletion = completionHandler
        if NetworkConnectivityManager.sharedInstance.reachability.connection != .unavailable {
            let _ = NetworkHTTPClient.performAlamofireRequest(endpoint,
                                                              image: image,
                                                              printResponse: print, completionHandler: completionHandler)
        } else {
//            APPDELEGATE.presentNoInternetPopupVC()
        }
    }
    
    internal static func performDataRequest(_ endpoint: Endpoint,
                                            completionHandler: @escaping RequestDataCompletion) {
        let _ = NetworkHTTPClient.performAlamofireDataRequest(endpoint, completionHandler: completionHandler)
    }
    
    internal static func stopRequest() {
        
        alamofireManager.session.getTasksWithCompletionHandler({ dataTasks, uploadTasks, downloadTasks in
                dataTasks.forEach { $0.cancel() }
                uploadTasks.forEach { $0.cancel() }
                downloadTasks.forEach { $0.cancel() }
            })
       // alamofireManager.session.invalidateAndCancel()
    }
    
    internal static func performAndReturnRequest(_ endpoint: Endpoint,
                                                 completionHandler: @escaping RequestCompletion) -> DataRequest? {
        return NetworkHTTPClient.performAlamofireRequest(endpoint, completionHandler: completionHandler)
    }
    internal static func performAndReturnRequest(_ endpoint: Endpoint,
                                                 image: UIImage,
                                                 completionHandler: @escaping RequestCompletion) -> DataRequest? {
        return NetworkHTTPClient.performAlamofireRequest(endpoint, image: image, completionHandler: completionHandler)
    }
    
    internal static func performAndReturnDataRequest(_ endpoint: Endpoint,
                                            completionHandler: @escaping RequestDataCompletion) -> DataRequest? {
        return NetworkHTTPClient.performAlamofireDataRequest(endpoint, completionHandler: completionHandler)
    }
    
    static func performAlamofireRequest(_ endpoint: Endpoint,
                                                printResponse print: Bool = true,
                                                completionHandler: @escaping RequestCompletion) -> DataRequest? {
        
        return preparedRequest(endpoint)?
            .validate()
            .responseJSON { (response) in
                if print {
                    
                    printResponse(url: endpoint.url, response: response)
                }
                switch response.result {
                case let .success(data):
//                    if let error = checkForError(in: data) {
//                        return completionHandler(.failure(error))
//                    }
                    return completionHandler(.success(data))
                case .failure(let error):
                    
                    if [NSURLErrorTimedOut, -1005, NSURLErrorNetworkConnectionLost].contains(error._code) {
                      
//                        if AppDelegate().retryCount == 0{
//                            AppDelegate().callAPI()
//                            AppDelegate().retryCount += 1
//                        } else {
//                            Utilities.hideProgress()
////                            APPDELEGATE.presentNoInternetPopupVC(popupType: .retry)
//                        }
                        return
                    }
                    let processedError = handleError(from: response)
                    return completionHandler(.failure(processedError))
                }
        }
    }
    
    static func performAlamofireRequest(_ endpoint: Endpoint,
                                        image: UIImage,
                                                printResponse print: Bool = true,
                                                completionHandler: @escaping RequestCompletion) -> DataRequest? {
        
        return preparedRequest(endpoint, image: image)?
            .validate()
            .responseJSON { (response) in
                if print {
                    
                    printResponse(url: endpoint.url, response: response)
                }
                switch response.result {
                case let .success(data):
                    if let error = checkForError(in: data) {
                        return completionHandler(.failure(error))
                    }
                    return completionHandler(.success(data))
                case .failure(let error):
                    
                    if [NSURLErrorTimedOut, -1005, NSURLErrorNetworkConnectionLost].contains(error._code) {
                      
//                        if AppDelegate().retryCount == 0{
//                            AppDelegate().callAPI()
//                            AppDelegate().retryCount += 1
//                        } else {
//                            Utilities.hideProgress()
////                            APPDELEGATE.presentNoInternetPopupVC(popupType: .retry)
//                        }
                        return
                    }
                    let processedError = handleError(from: response)
                    return completionHandler(.failure(processedError))
                }
        }
    }
    
    private static func performAlamofireDataRequest(_ endpoint: Endpoint,
                                                    printResponse print: Bool = true,
                                                completionHandler: @escaping RequestDataCompletion) -> DataRequest? {
        return preparedRequest(endpoint)?
            .validate()
            .responseData { (response) in
                if print {
                    //printResponse(url: endpoint.url, response: response)
                }
                switch response.result {
                case let .success(data):
                    if let error = checkForError(in: data) {
                        return completionHandler(.failure(error))
                    }
                    return completionHandler(.success(data))
                case .failure(let error):
                    if [NSURLErrorTimedOut, -1005, NSURLErrorNetworkConnectionLost].contains(error._code) {
                        
//                        if AppDelegate().retryCount == 0{
//                            AppDelegate().callAPI()
//                            AppDelegate().retryCount += 1
//                        } else {
//                            Utilities.hideProgress()
////                            APPDELEGATE.presentNoInternetPopupVC(popupType: .retry)
//                        }
                        return
                    }
                    let processedError = handleError(from: response)
                    return completionHandler(.failure(processedError))
                }
        }
    }
    

    
    private static func preparedRequest(_ endpoint: Endpoint) -> DataRequest? {
        guard var urlRequest = try? URLRequest(url: endpoint.url, method: endpoint.method, headers: endpoint.headers) else { return nil }
        urlRequest.timeoutInterval = 40
        if let params = endpoint.params {
            urlRequest = try! endpoint.encoding.encode(urlRequest, with: params)
        } else if let httpBody = endpoint.httpData {
            urlRequest.httpBody = httpBody
            urlRequest.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            urlRequest.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Accept")
        }
        let request = alamofireManager.request(urlRequest)
        print("\n\n")
        print("-------------------------------  START REQUEST -------------------------------")
//        AppDelegate().retryCount = 0
        print("\n\n")
        printRequest(request: request)
        return request
    }

    private static func preparedRequest(_ endpoint: Endpoint, image: UIImage) -> UploadRequest? {
        guard var urlRequest = try? URLRequest(url: endpoint.url, method: endpoint.method, headers: endpoint.headers) else {
            return nil
        }
        urlRequest.timeoutInterval = 40
        
        if let params = endpoint.params {
            do {
                urlRequest = try endpoint.encoding.encode(urlRequest, with: params)
            } catch {
                // Handle encoding error
                print("Encoding error: \(error)")
                return nil
            }
        } else if let httpBody = endpoint.httpData {
            urlRequest.httpBody = httpBody
            urlRequest.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            urlRequest.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Accept")
        }
        
        var uploadRequest: UploadRequest?
        
        alamofireManager.upload(
            multipartFormData: { multipartFormData in
                // Append image data
                if let imageData = image.jpegData(compressionQuality: 0.8) {
                    multipartFormData.append(imageData, withName: "image", fileName: "image.jpg", mimeType: "image/jpeg")
                }
                
                // Append parameters
                if let params = endpoint.params {
                    for (key, value) in params {
                        if let data = "\(value)".data(using: .utf8) {
                            multipartFormData.append(data, withName: key)
                        }
                    }
                }
            },
            with: urlRequest
        ) { encodingResult in
            switch encodingResult {
            case .success(let request, _, _):
                uploadRequest = request
            case .failure(let error):
                // Handle encoding error
                print("Encoding error: \(error)")
            }
        }
        
        print("\n\n")
        print("-------------------------------  START REQUEST -------------------------------")
        print("\n\n")
        if let uploadRequest = uploadRequest {
            printUploadRequest(request: uploadRequest)
        }
        return uploadRequest
    }


    
    private static func checkForError(in responseData: Any) -> URError? {
        let json = responseData as? [String : Any] ?? [:]
        guard let success = json["status"] as? String,
            success == "failed" else {
                return nil
        }
        let errorData = ErrorData(jsonError: json)
        return .api(data: errorData)
    }
    
    private static func handleError(from response: DataResponse<Data>) -> URError {
        guard let responseData = response.data else { return .base }
        return NetworkHTTPClient.extractError(from: responseData)
    }
    
    private static func handleError(from response: DataResponse<Any>) -> URError {
        guard let responseData = response.data else { return .base }
        return NetworkHTTPClient.extractError(from: responseData)
    }
    
    private static func extractError(from data: Data) -> URError {
        guard let responseJSON = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
                return .base
            }
        
        let errorData = ErrorData(jsonError: responseJSON ?? [:])
        return .api(data: errorData)
    }
    
}


//MARK: - Request/Response
//Debugging
extension NetworkHTTPClient {
    
    static func printRequest(request: DataRequest) {
        print("RequestURL: \(request.request?.url?.absoluteString ?? "")")
        if let jsonHeaders = request.request?.allHTTPHeaderFields {
            do {
                let data = try JSONSerialization.data(withJSONObject: jsonHeaders, options: [])
                if let headerString = String(data: data, encoding: String.Encoding.utf8) {
                    print("RequestHeaders: \(headerString)")
                }
            } catch {
                print("Exception occurs")
            }
        }
        
        if let data = request.request?.httpBody {
            if let jsonString = String(data: data, encoding: String.Encoding.utf8) {
                print("RequestJSON: \(jsonString)")
            }
        } else {
            print("Unknown request body")
        }
    }
    static func printUploadRequest(request: UploadRequest) {
        print("RequestURL: \(request.request?.url?.absoluteString ?? "")")
        if let jsonHeaders = request.request?.allHTTPHeaderFields {
            do {
                let data = try JSONSerialization.data(withJSONObject: jsonHeaders, options: [])
                if let headerString = String(data: data, encoding: String.Encoding.utf8) {
                    print("RequestHeaders: \(headerString)")
                }
            } catch {
                print("Exception occurs")
            }
        }
        
        if let data = request.request?.httpBody {
            if let jsonString = String(data: data, encoding: String.Encoding.utf8) {
                print("RequestJSON: \(jsonString)")
            }
        } else {
            print("Unknown request body")
        }
    }
    
    static func printResponse(url : String, response : DataResponse<Any>) {
        print("ResponseURL:\(url)")

        if let jsonHeaders = response.response?.allHeaderFields {
            do {
                let data = try JSONSerialization.data(withJSONObject: jsonHeaders, options: [])
                if let headerString = String(data: data, encoding: String.Encoding.utf8) {
                    print("ResponseHeaders: \(headerString)")
                }
            } catch {
                print("Exception occurs")
            }
        }
        
        switch response.result {
        case .success(let JSON):
            
            if let jsonAttributes = JSON as? [String:Any] {
                do {
                    let data = try JSONSerialization.data(withJSONObject: jsonAttributes, options: [])
                    if let jsonString = String(data: data, encoding: String.Encoding.utf8) {
                        print("ResponseJSON: \(jsonString)")
                    }
                } catch {
                    print("Exception occurs")
                }
            } else if let data = response.data {
                if let jsonString = String(data: data, encoding: String.Encoding.utf8) {
                    print("ResponseString: \(jsonString)")
                }
            } else {
                print("Unknown response")
            }
            break
        case .failure(let error):
            
            print("ResponseError: \(error)")
        }
        print("\n\n")
        print("-------------------------------  END REQUEST -------------------------------")
        print("\n\n")
    }
    
}
