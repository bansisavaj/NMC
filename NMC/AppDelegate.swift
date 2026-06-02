//
//  AppDelegate.swift
//  NMC
//
//  Created by Kalpit Rathod on 26/06/23.
//

import UIKit
import SideMenu
import IQKeyboardManagerSwift
import CoreLocation

     @main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    var locManager = CLLocationManager()

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        self.setDefaults()
        locManager.requestWhenInUseAuthorization()
        IQKeyboardManager.shared.enable = true
       
        return true
    }
    
    fileprivate func setDefaults()
    {
        SideMenuManager.default.menuPresentMode = .viewSlideInOut
        SideMenuManager.default.menuAnimationFadeStrength = 0.5
        SideMenuManager.default.menuWidth = UIScreen.main.bounds.size.width / 1.5
        SideMenuManager.default.menuFadeStatusBar = true
        SideMenuManager.default.menuDismissOnPush = true
        SideMenuManager.default.menuEnableSwipeGestures = true
        SideMenuManager.default.menuAllowPushOfSameClassTwice = true
        SideMenuManager.default.menuAnimationBackgroundColor = UIColor.clear
        
        UserDefaults.standard.set(false, forKey: "_UIConstraintBasedLayoutLogUnsatisfiable")
        
    }

    // MARK: UISceneSession Lifecycle
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}
