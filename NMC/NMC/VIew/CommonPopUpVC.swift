//
//  CommonPopUpVC.swift
//  OurCity
//
//  Created by Kalpit Rathod on 11/02/23.
//
import UIKit
import SwiftyJSON
import SwiftEntryKit

protocol SelectDepartmentDelegate {
    func selectDepartment(departmentList: DepartmentList)
    func selectZone(zoneData: ZoneData)
    func selectWard(wardData: WardData)
    func selectStreet(streetData: StreetData)

}

enum SelectedPopupType {
    case zone
    case department
    case ward
    case street

}

class CommonPopUpVC: UIViewController {
    
    @IBOutlet var tfSearch: UITextField!
    @IBOutlet var viewSearch: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tbnVwHeightConst: NSLayoutConstraint!
    
    var value1forViewHeight: CGFloat = 0
    var viewModel = SmartBoxViewModel()
    var zoneViewModel = ZoneListViewModel()
    var wardViewModel = WardsViewModel()
    var streetViewModel = StreetViewModel()
    var selectedPopupType: SelectedPopupType = .department
    var delegate: SelectDepartmentDelegate!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.sectionHeaderHeight = UITableView.automaticDimension
        self.tableView.register(cell:CommonPopupCell.self)
        self.tableView.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        self.tfSearch.addTarget(self, action: #selector(self.didTextFieldChanged(_:)), for: .editingChanged)
        
    }
    @objc func didTextFieldChanged(_ textField: UITextField) {
        switch self.selectedPopupType {
        case .department:
            self.viewModel.searchResult(searchTxt: textField.text ?? "")
            
        case .zone:
            self.zoneViewModel.searchResult(searchTxt: textField.text ?? "")
            
        case .ward:
            self.wardViewModel.searchResult(searchTxt: textField.text ?? "")
        
        case .street:
            self.streetViewModel.searchResult(searchTxt: textField.text ?? "")
            
        }
        self.tableView.reloadData()

    }
    
    @IBAction func clickToClose(_ sender: UIButton) {
    }
    @IBAction func btnClosedAction(_ sender: UIButton) {
        SwiftEntryKit.dismiss()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.tableView.removeObserver(self, forKeyPath: "contentSize")
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if keyPath == "contentSize"{
            if object is UITableView{
                if let newValue = change?[.newKey] {
                    let newSize = newValue as! CGSize
                    let value1 = newSize.height
                    let value2 = self.view.frame.height * 0.9
                    self.tbnVwHeightConst.constant = min(CGFloat(value1), value2)
                }
            }
        }
    }
}

//MARK:- UITableViewDelegate , UITableViewDataSource
extension CommonPopUpVC : UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch self.selectedPopupType {
        case .department:
            if self.viewModel.isFiltered {
                return self.viewModel.searchResults.count
            } else {
                return self.viewModel.departmentList.count
            }
        case .zone:
            if self.zoneViewModel.isFiltered {
                return self.zoneViewModel.searchResults.count
            } else {
                return self.zoneViewModel.zoneData.count
            }
        case .ward:
            if self.wardViewModel.isFiltered {
                return self.wardViewModel.searchResults.count
            } else {
                return self.wardViewModel.wardData.count
            }
        case .street:
            if self.streetViewModel.isFiltered {
                return self.streetViewModel.searchResults.count
            } else {
                return self.streetViewModel.streetData.count
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeue(withClass: CommonPopupCell.self, for: indexPath) else {
            return UITableViewCell()
        }
        switch self.selectedPopupType {
        case .department:
            if self.viewModel.isFiltered {
                let dict = self.viewModel.searchResults[indexPath.row]
                cell.lbl.text = dict.title
                
            } else {
                let dict = self.viewModel.departmentList[indexPath.row]
                cell.lbl.text = dict.title
            }
        case .zone:
            if self.zoneViewModel.isFiltered {
                let dict = self.zoneViewModel.searchResults[indexPath.row]
                cell.lbl.text = dict.zoneName
                
            } else {
                let dict = self.zoneViewModel.zoneData[indexPath.row]
                cell.lbl.text = dict.zoneName
            }
        case .ward:
            if self.wardViewModel.isFiltered {
                let dict = self.wardViewModel.searchResults[indexPath.row]
                cell.lbl.text = dict.wardDesc
                
            } else {
                let dict = self.wardViewModel.wardData[indexPath.row]
                cell.lbl.text = dict.wardDesc
            }
        case .street:
            if self.streetViewModel.isFiltered {
                let dict = self.streetViewModel.searchResults[indexPath.row]
                cell.lbl.text = dict.streetDesc
                
            } else {
                let dict = self.streetViewModel.streetData[indexPath.row]
                cell.lbl.text = dict.streetDesc
            }
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch self.selectedPopupType {
        case .department:
            if self.viewModel.isFiltered {
                let dict = self.viewModel.searchResults[indexPath.row]
                self.delegate.selectDepartment(departmentList: dict)
                
            } else {
                let dict = self.viewModel.departmentList[indexPath.row]
                self.delegate.selectDepartment(departmentList: dict)
                
            }
        case .zone:
            if self.zoneViewModel.isFiltered {
                let dict = self.zoneViewModel.searchResults[indexPath.row]
                self.delegate.selectZone(zoneData: dict)
                
            } else {
                let dict = self.zoneViewModel.zoneData[indexPath.row]
                self.delegate.selectZone(zoneData: dict)
                
            }
        case .ward:
            if self.wardViewModel.isFiltered {
                let dict = self.wardViewModel.searchResults[indexPath.row]
                self.delegate.selectWard(wardData: dict)
                
            } else {
                let dict = self.wardViewModel.wardData[indexPath.row]
                self.delegate.selectWard(wardData: dict)
                
            }
        case .street:
            if self.streetViewModel.isFiltered {
                let dict = self.streetViewModel.searchResults[indexPath.row]
                self.delegate.selectStreet(streetData: dict)
                
            } else {
                let dict = self.streetViewModel.streetData[indexPath.row]
                self.delegate.selectStreet(streetData: dict)

            }
        }
        SwiftEntryKit.dismiss()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
