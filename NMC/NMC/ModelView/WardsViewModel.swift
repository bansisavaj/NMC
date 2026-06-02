//
//  WardsViewModel.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import Foundation

class WardsViewModel: NSObject {
    
    var wardData = [WardData]()
    var selectedWardData: WardData!

    var searchResults = [WardData]()
    var isFiltered = false

    func getWardList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        WardsListRequest.getWardList(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseWardList.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.wardData = model.data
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
            for dicData in self.wardData {
                let isMachingWorker : NSString = (dicData.wardDesc) as NSString
                let range = isMachingWorker.lowercased.range(of: searchTxt, options: NSString.CompareOptions.caseInsensitive, range: nil,   locale: nil)
                if range != nil {
                    searchResults.append(dicData)
                }
            }
        } else {
            isFiltered = false
            self.searchResults = self.wardData
        }
    }
}
