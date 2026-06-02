//
//  SmartBoxViewModel.swift
//  NMC
//
//  Created by bansi savaj on 10/07/23.
//

import Foundation

class SmartBoxViewModel: NSObject {
    
    var departmentList = [DepartmentList]()
    var searchResults = [DepartmentList]()
    var isFiltered = false

    func getDepartmentList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        SmartBoxRequest.getDepartmentList(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBaseDepartment.self, from: jsonData)
                    if model.statusCode == 200 {
                        self.departmentList = model.data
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
    
    func getSmartBoxList(with params: [String: Any],completion: @escaping (Bool) -> Void) {
        Utilities.showProgress()
        SmartBoxRequest.smartIdeaBoxForm(param: params) { (result) in
            DispatchQueue.main.async {
                Utilities.hideProgress()

            }
            switch result {
            case .success(let response):
                do {
                    let decoder = JSONDecoder()
                    let jsonData = try JSONSerialization.data(withJSONObject: response, options: [])
                    let model = try decoder.decode(ModelBase.self, from: jsonData)
                    if model.statusCode == "200" {
                        presentToastViewController(message: model.statusDesc)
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
            for dicData in self.departmentList {
                let isMachingWorker : NSString = (dicData.title!) as NSString
                let range = isMachingWorker.lowercased.range(of: searchTxt, options: NSString.CompareOptions.caseInsensitive, range: nil,   locale: nil)
                if range != nil {
                    searchResults.append(dicData)
                }
            }
        } else {
            isFiltered = false
            self.searchResults = self.departmentList
        }
    }
}
