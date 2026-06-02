//
//  UITableView+Helpers.swift
//  UpRize
//
//  Created by Vishal_Malvi on 09/03/21.
//  Copyright © 2021 Vtech Inc. All rights reserved.
//

import UIKit

import Foundation
import UIKit

extension UITableView {
    
    func register<T: UITableViewCell>(cell cellClass: T.Type) {
        let nib = UINib.init(nibName: T.cellID, bundle: Bundle.main)
        register(nib, forCellReuseIdentifier: T.cellID)
    }
    
    func dequeue<T: UITableViewCell>(withClass cellClass: T.Type, for indexPath: IndexPath) -> T? {
        return dequeueReusableCell(withIdentifier: T.cellID, for: indexPath) as? T
    }
    
    func register<T: UITableViewHeaderFooterView>(header headerClass: T.Type) {
        let nib = UINib.init(nibName: T.classAsString, bundle: Bundle.main)
        register(nib, forHeaderFooterViewReuseIdentifier: T.classAsString)
    }
    
    func dequeue<T: UITableViewHeaderFooterView>(withHeaderClass headerClass: T.Type) -> T? {
        return dequeueReusableHeaderFooterView(withIdentifier: T.classAsString) as? T
    }
    
    func disableStickyHeader(headerHeight: CGFloat) {
        self.tableHeaderView = UIView(frame: CGRect(x: 0, y: 0, width: self.bounds.size.width, height: headerHeight))
        self.contentInset = UIEdgeInsets(top: -headerHeight, left: 0, bottom: 0, right: 0)
    }
    
}

extension UITableViewCell {
    static var cellID: String {
        return "\(self)"
    }
    
    var tableViewObj: UITableView? {
        var view = superview
        while let v = view, v.isKind(of: UITableView.self) == false {
            view = v.superview
        }
        return view as? UITableView
    }
    
  /*  var parentViewController: UIViewController? {
        var parentResponder: UIResponder? = self
        while parentResponder != nil {
            parentResponder = parentResponder!.next
            if let viewController = parentResponder as? UIViewController {
                return viewController
            }
        }
        return nil
    } */
}

extension UICollectionView {
    func register<T: UICollectionViewCell>(cell cellClass: T.Type) {
        register(cellWith: T.cellID)
    }
    
    func register(cellWith cellID: String) {
        register(UINib.init(nibName: cellID, bundle: nil), forCellWithReuseIdentifier: cellID)
    }
    
    func dequeue<T: UICollectionViewCell>(withClass cellClass: T.Type, for indexPath: IndexPath) -> T? {
        return dequeueReusableCell(withReuseIdentifier: T.cellID, for: indexPath) as? T
    }
    
    func register<T: UICollectionReusableView>(header headerClass: T.Type) {
        let nib = UINib.init(nibName: T.classAsString, bundle: Bundle.main)
        register(nib, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: T.classAsString)
    }
    
    func register<T: UICollectionReusableView>(footer footerClass: T.Type) {
        let nib = UINib.init(nibName: T.classAsString, bundle: Bundle.main)
        register(nib, forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter, withReuseIdentifier: T.classAsString)
    }
    
    func dequeue<T: UICollectionReusableView>(reusableView class: T.Type, ofKind kind: String, for indexPath: IndexPath) -> T? {
        return dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: T.classAsString, for: indexPath) as? T
    }
    
    func selectedItems<T>(allItems: [T]) -> [T] {
        guard let indexPaths = indexPathsForSelectedItems else { return [] }
        return indexPaths.map({ allItems[$0.row] })
    }
}
extension UICollectionViewCell {
    static var cellID: String {
        return "\(self)"
    }
}
