//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import Foundation
import SwiftyJSON

class ContactUsViewModel: NSObject {
    
    var contactDetails: ModelContact!
    
    func getContactDetails(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        ContactRequest.getContactDetails(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseContactUs.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.contactDetails = model.data
                        completion(true)
                    } else {
                        completion(false)
                    }
                } catch {
                    presentToastViewController(message: error.localizedDescription)
                    completion(false)
                }
            case .failure(let error):
                print(error.message)
                presentToastViewController(message: error.message)
                completion(false)
            }
        }
    }
}
