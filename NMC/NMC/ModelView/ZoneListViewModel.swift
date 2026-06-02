//
//  File.swift
//  NMC
//
//  Created by bansi savaj on 11/07/23.
//

import Foundation

class ZoneListViewModel: NSObject {
    
    var zoneData = [ZoneData]()
    var zoneDetails: ZoneDetails!
    var searchResults = [ZoneData]()
    var isFiltered = false

    func getZoneList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        ZoneRequest.getZoneList(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseZoneList.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.zoneData = model.data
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
    func getZoneDetails(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        ZoneRequest.getZoneDetails(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()
            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseZoneDetails.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.zoneDetails = model.data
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
            for dicData in self.zoneData {
                let isMachingWorker : NSString = (dicData.zoneName) as NSString
                let range = isMachingWorker.lowercased.range(of: searchTxt, options: NSString.CompareOptions.caseInsensitive, range: nil,   locale: nil)
                if range != nil {
                    searchResults.append(dicData)
                }
            }
        } else {
            isFiltered = false
            self.searchResults = self.zoneData
        }
    }
}
