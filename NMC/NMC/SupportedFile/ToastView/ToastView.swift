import UIKit
import SwiftEntryKit
class ToastView: UIView {

    @IBOutlet weak var labelMessage: UILabel!
    @IBOutlet var toastView: UIView!
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        toastView = loadFromNib()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        toastView = loadFromNib()
    }
    
    
    static func presentToast(body: String?, duration: Double = .infinity, dismissButtonAction: (() -> Void)? = nil) {
        
        let view = ToastView(frame: .zero)
        
        view.labelMessage.text = body
        view.labelMessage.textColor = UIColor.black

        var attributes = EKAttributes.InteractiveToastPreset(displayDuration: .init(duration), screenBackground: .color(color: EKColor.clear))
        attributes.position = .center
        SwiftEntryKit.display(entry: view, using: attributes)

    }
    
    static func dismiss() {
        SwiftEntryKit.dismiss()
    }
    
}

extension EKAttributes {
    
    static func InteractivePopupPreset(displayDuration: EKAttributes.DisplayDuration = .infinity, screenBackground: EKAttributes.BackgroundStyle = .color(color: EKColor.black.with(alpha: 0.4)), screenInteraction: EKAttributes.UserInteraction = .forward) -> EKAttributes {
        var attributes = EKAttributes.centerFloat
        attributes.screenBackground = screenBackground
        attributes.entranceAnimation = .init(scale: .init(from: 0.9, to: 1, duration: 0.4, spring: .init(damping: 0.8, initialVelocity: 0)), fade: .init(from: 0, to: 1, duration: 0.25))
        attributes.exitAnimation = .init(scale: .init(from: 1, to: 0.4, duration: 0.4, spring: .init(damping: 1, initialVelocity: 0)), fade: .init(from: 1, to: 0, duration: 0.25))
        attributes.displayDuration = displayDuration
        attributes.entryInteraction = .absorbTouches
        attributes.screenInteraction = screenInteraction
        attributes.popBehavior = .overridden
        attributes.positionConstraints = EKAttributes.PositionConstraints(verticalOffset: 0, size: .intrinsic, maxSize: .sizeToWidth)
        //attributes.scroll = .enabled(swipeable: false, pullbackAnimation: .jolt)
        attributes.scroll = .disabled

        // Give the entry the width of the screen minus 20pts from each side, the height is decided by the content's contraint's
        attributes.positionConstraints.size = .init(width: .offset(value: 8), height: .intrinsic)

        // Give the entry maximum width of the screen minimum edge - thus the entry won't grow much when the device orientation changes from portrait to landscape mode.
        let edgeWidth = min(UIScreen.main.bounds.width, UIScreen.main.bounds.height)

        attributes.positionConstraints.maxSize = .init(width: .constant(value: edgeWidth), height: .offset(value: 8))

        return attributes
    }
    
    static func InteractiveToastPreset(displayDuration: EKAttributes.DisplayDuration = .infinity, screenBackground: EKAttributes.BackgroundStyle = .color(color: EKColor.black.with(alpha: 0.4)), screenInteraction: EKAttributes.UserInteraction = .forward) -> EKAttributes {
        var attributes = EKAttributes.bottomToast
        attributes.screenBackground = screenBackground
        attributes.displayDuration = displayDuration
        attributes.entryInteraction = .absorbTouches
        attributes.screenInteraction = screenInteraction
        return attributes
    }
    
}

//extension UIViewController {
    
    func presentToastViewController(message: String?,
                         duration: Double = 4) {
        ToastView.presentToast(body: message, duration: duration)
    }
        
    func dismissToast() {
        ToastView.dismiss()
    }
//}

extension UIView {
    
    func loadFromNib() -> UIView? {
        guard let view = Bundle.main.loadNibNamed(self.className, owner: self, options: nil)!.first as? UIView else { return nil }
        view.translatesAutoresizingMaskIntoConstraints = false
        addSubview(view)
        addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "|-0-[view]-0-|", options: [], metrics: nil, views: ["view": view]))
        addConstraints(NSLayoutConstraint.constraints(withVisualFormat: "V:|-0-[view]-0-|", options: [], metrics: nil, views: ["view": view]))
        return view
        }
}

extension NSObject {
    
    static var classAsString : String {
        return String(describing: self)
    }
    
    public var className: String {
        return NSStringFromClass(type(of: self)).components(separatedBy: ".").last!
    }
}
