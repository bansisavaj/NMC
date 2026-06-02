//
//  ImagePicker.swift
//  Pictopage
//
//  Created by Grewon on 17/09/19.
//  Copyright © 2019 Grewon. All rights reserved.
//

import UIKit
import Foundation
import Photos

class ImagePicker: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    var picker = UIImagePickerController();
    var alert = UIAlertController(title: "Choose Image", message: nil, preferredStyle: .actionSheet)
    var viewController: UIViewController?
    var pickImageCallback : ((UIImage, String) -> ())?;
    
    override init(){
        super.init()
    }
    
    func pickImage(_ viewController: UIViewController, viewName: UIView, _ callback: @escaping ((UIImage, String) -> ())) {
        pickImageCallback = callback;
        self.viewController = viewController;
        
        let cameraAction = UIAlertAction(title: "Camera", style: .default){
            UIAlertAction in
            self.openCamera()
        }
        let galleryAction = UIAlertAction(title: "Gallery", style: .default){
            UIAlertAction in
            self.openGallery()
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel){
            UIAlertAction in
        }
        
        // Add the actions
        picker.delegate = self
        alert.addAction(cameraAction)
        alert.addAction(galleryAction)
        alert.addAction(cancelAction)
//        alert.popoverPresentationController?.sourceView = self.viewController!.view
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            alert.popoverPresentationController?.sourceView = viewName // so that iPads won't crash
        }
        
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func pickCameraonly(_ viewController: UIViewController, viewName: UIView, _ callback: @escaping ((UIImage, String) -> ())) {
        pickImageCallback = callback;
        self.viewController = viewController;
        
        let cameraAction = UIAlertAction(title: "Camera", style: .default){
            UIAlertAction in
            self.openCamera()
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel){
            UIAlertAction in
        }
        
        // Add the actions
        picker.delegate = self
        alert.addAction(cameraAction)
        alert.addAction(cancelAction)
//        alert.popoverPresentationController?.sourceView = self.viewController!.view
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            alert.popoverPresentationController?.sourceView = viewName // so that iPads won't crash
        }
        
        viewController.present(alert, animated: true, completion: nil)
    }

    
    
    func openCamera(){
        alert.dismiss(animated: true, completion: nil)
        AVCaptureDevice.requestAccess(for: AVMediaType.video) { response in
            if response
            {
                print("Access")
                DispatchQueue.main.async {
                    if(UIImagePickerController .isSourceTypeAvailable(.camera)){
                        self.picker.sourceType = .camera
                        self.viewController!.present(self.picker, animated: true, completion: nil)
                    } else {
                        
                        let alertController = UIAlertController(title: "Warning", message: "You don't have camera", preferredStyle: UIAlertController.Style.alert)
                        
                        let okAction = UIAlertAction(title: "OK", style: UIAlertAction.Style.default) {
                            (result : UIAlertAction) -> Void in
                            print("OK")
                        }
                        alertController.addAction(okAction)
                        self.viewController!.present(alertController, animated: true, completion: nil)
                    }
                }
            }
            else
            {
                DispatchQueue.main.async {
                    let alert = UIAlertController(title: "Permission Required!", message: "We respect your privacy. However, request your consent to access device camera. This will help us validate your authenticity and liveliness.\nClick on OK -> Camera", preferredStyle: .alert)
                    
                    alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { (UIAlertAction) in
                        if let url = NSURL(string: UIApplication.openSettingsURLString) as URL? {
                            if #available(iOS 10.0, *) {
                                UIApplication.shared.open(url, options: [:], completionHandler: nil)
                            } else {
                                // Fallback on earlier versions
                                UIApplication.shared.openURL(url)
                            }
                        }
                    }))
                    self.viewController!.present(alert, animated: true, completion: nil)
                }
            }
        }
    }
    
    func openGallery(){
        alert.dismiss(animated: true, completion: nil)

        let status = PHPhotoLibrary.authorizationStatus()

        switch status {
        case .authorized:
            picker.sourceType = .photoLibrary
            self.viewController!.present(picker, animated: true, completion: nil)
            
        case .denied:
            let alert = UIAlertController(title: "Permission Required!", message: "We respect your privacy. However, request your consent to access device gallery. This will help us validate your authenticity and liveliness.\nClick on OK -> Photos -> All Photos", preferredStyle: .alert)

            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { (UIAlertAction) in
                if let url = NSURL(string: UIApplication.openSettingsURLString) as URL? {
                    if #available(iOS 10.0, *) {
                      UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    } else {
                      // Fallback on earlier versions
                      UIApplication.shared.openURL(url)
                    }
                }
            }))
            self.viewController!.present(alert, animated: true, completion: nil)

        case .notDetermined:
            picker.sourceType = .photoLibrary
            self.viewController!.present(picker, animated: true, completion: nil)

        case .restricted:
            print("restricted")

        case .limited:
            picker.sourceType = .photoLibrary
            self.viewController!.present(picker, animated: true, completion: nil)

        @unknown default:
            break
        }

    }
    
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true, completion: nil)
        
        let url = info[.referenceURL] as! NSURL
        if let image = info[.originalImage] as? UIImage { pickImageCallback?(image, url.lastPathComponent ?? "") } else {
//            fatalError("Expected a dictionary containing an image, but was provided the following: \(info)")
        }
        
    }
    
//    @objc func imagePickerController(_ picker: UIImagePickerController, pickedImage: UIImage?) {
//    }
    
}

struct ImageHeaderData{
    static var PNG: [UInt8] = [0x89]
    static var JPEG: [UInt8] = [0xFF]
    static var GIF: [UInt8] = [0x47]
    static var TIFF_01: [UInt8] = [0x49]
    static var TIFF_02: [UInt8] = [0x4D]
}


extension NSData{
    var imageFormat: String{
        var buffer = [UInt8](repeating: 0, count: 1)
        self.getBytes(&buffer, range: NSRange(location: 0,length: 1))
        if buffer == ImageHeaderData.PNG
        {
            return ".png"
        } else if buffer == ImageHeaderData.JPEG
        {
            return ".jpg"
        } else if buffer == ImageHeaderData.GIF
        {
            return ".gif"
        } else if buffer == ImageHeaderData.TIFF_01 || buffer == ImageHeaderData.TIFF_02{
            return ".tiff"
        } else{
            return ".png"
        }
    }
}
