//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Foundation

class StreetViewModel: NSObject {
    
    var streetData = [StreetData]()
    var selectedStreetData: StreetData!

    var searchResults = [StreetData]()
    var isFiltered = false

    func getStreetList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        StreetListRequest.getStreetList(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseStreetList.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.streetData = model.data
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
    func searchResult(searchTxt: String) {
        self.searchResults.removeAll()
        if searchTxt.count != 0 {
            isFiltered = true
            for dicData in self.streetData {
                let isMachingWorker : NSString = (dicData.streetDesc) as NSString
                let range = isMachingWorker.lowercased.range(of: searchTxt, options: NSString.CompareOptions.caseInsensitive, range: nil,   locale: nil)
                if range != nil {
                    searchResults.append(dicData)
                }
            }
        } else {
            isFiltered = false
            self.searchResults = self.streetData
        }
    }
}
