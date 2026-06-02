import UIKit


class UITextFieldX: UITextField {
    
    @IBInspectable var leftImage: UIImage? {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable var leftPadding: CGFloat = 0 {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable var rightImage: UIImage? {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable var rightPadding: CGFloat = 0 {
        didSet {
            updateView()
        }
    }
    
    private var _isRightViewVisible: Bool = true
    var isRightViewVisible: Bool {
        get {
            return _isRightViewVisible
        }
        set {
            _isRightViewVisible = newValue
            updateView()
        }
    }
    
    func updateView() {
        setLeftImage()
        setRightImage()
        
        // Placeholder text color
        attributedPlaceholder = NSAttributedString(string: placeholder != nil ?
            placeholder! :
            "", attributes:[NSAttributedString.Key.foregroundColor: tintColor!])
    }
    
    func setLeftImage() {
        leftViewMode = .always
        var view: UIView
        
        if let image = leftImage {
            let imageView = UIImageView(frame: CGRect(x: leftPadding, y: 0, width: 20, height: 20))
            imageView.image = image
            // Note: In order for your image to use the tint color, you have to select the image in the Assets.xcassets and change the "Render As" property to "Template Image".
            imageView.tintColor = tintColor
            
            var width = imageView.frame.width + leftPadding
            
            if borderStyle == .none || borderStyle == .line {
                width += 5
            }
            
            view = UIView(frame: CGRect(x: 0, y: 0, width: width, height: 20))
            view.addSubview(imageView)
        } else {
            view = UIView(frame: CGRect(x: 0, y: 0, width: leftPadding, height: 20))
        }
        
        leftView = view
    }
    
    func setRightImage() {
        rightViewMode = .always
        
        var view: UIView
        
        if let image = rightImage, isRightViewVisible {
            let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
            imageView.image = image
            // Note: In order for your image to use the tint color, you have to select the image in the Assets.xcassets and change the "Render As" property to "Template Image".
            imageView.tintColor = tintColor
            
            var width = imageView.frame.width + rightPadding
            
            if borderStyle == .none || borderStyle == .line{
                width += 5
            }
            
            view = UIView(frame: CGRect(x: 0, y: 0, width: width, height: 20))
            view.addSubview(imageView)
            
        } else {
            view = UIView(frame: CGRect(x: 0, y: 0, width: rightPadding, height: 20))
        }
        
        rightView = view
    }
    
    
    // MARK: - Corner Radius
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet {
            self.layer.cornerRadius = cornerRadius
        }
    }
}
extension UIView {
    func AddSubViewtoParentViewWithRect(parentview: UIView! , subview: UIView! ,frame: CGRect){
        subview.translatesAutoresizingMaskIntoConstraints = false
        parentview.addSubview(subview);
        parentview.addConstraint(NSLayoutConstraint(item: subview!, attribute: NSLayoutConstraint.Attribute.top, relatedBy: NSLayoutConstraint.Relation.equal, toItem: parentview, attribute: NSLayoutConstraint.Attribute.top, multiplier: 1.0, constant: frame.origin.y))
        parentview.addConstraint(NSLayoutConstraint(item: subview!, attribute: NSLayoutConstraint.Attribute.leading, relatedBy: NSLayoutConstraint.Relation.equal, toItem: parentview, attribute: NSLayoutConstraint.Attribute.leading, multiplier: 1.0, constant: 0.0))
        parentview.addConstraint(NSLayoutConstraint(item: subview!, attribute: NSLayoutConstraint.Attribute.bottom, relatedBy: NSLayoutConstraint.Relation.equal, toItem: parentview, attribute: NSLayoutConstraint.Attribute.bottom, multiplier: 1.0, constant: 0.0))
        parentview.addConstraint(NSLayoutConstraint(item: subview!, attribute: NSLayoutConstraint.Attribute.trailing, relatedBy: NSLayoutConstraint.Relation.equal, toItem: parentview, attribute: NSLayoutConstraint.Attribute.trailing, multiplier: 1.0, constant: 0.0))
        parentview.layoutIfNeeded()
    }
}
//MARK: - Animation Enum
enum Animations {
    case easeIn
    case easeOut
    case easeInOut
    case arrowUp
    case arrowDown
    case scaleIn
    case scaleOut
    case transitionIn
    case transitionOut
    case transOut

    func performAnimation(forView v: UIView, isShow: Bool? = true, scale: CGFloat? = 0.0, duration: TimeInterval, animated: Bool? = false) {
        switch self {
        case .easeInOut:
            UIView.animate(withDuration: duration, delay: 0, options: .curveEaseInOut, animations: {
                v.alpha = isShow! ? 1 : 0
                v.isHidden = isShow! ? false : true
                v.layoutIfNeeded()
            })
        case .easeIn:
            UIView.animate(withDuration: duration, delay: 0, options: .curveEaseIn, animations: {
                v.alpha = isShow! ? 1 : 0
                v.isHidden = isShow! ? false : true
                v.layoutIfNeeded()
            })
        case .easeOut:
            UIView.animate(withDuration: duration, delay: 0, options: .curveEaseOut, animations: {
                v.alpha = isShow! ? 1 : 0
                v.isHidden = isShow! ? false : true
                v.layoutIfNeeded()
            })
        case .arrowUp:
            UIView.animate(withDuration: (animated! ? duration : 0)) {
                v.transform = CGAffineTransform(rotationAngle: .pi)
                v.layoutIfNeeded()
            }
        case .arrowDown:
            UIView.animate(withDuration: (animated! ? duration : 0)) {
                v.transform = CGAffineTransform(rotationAngle: 0)
                v.layoutIfNeeded()
            }
        case .scaleIn:
            v.transform = CGAffineTransform(scaleX: scale!, y: scale!)
            v.alpha = 0

            UIView.animate(withDuration: duration) {
                v.transform = .identity
                v.alpha = 1
                v.layoutIfNeeded()
            }
        case .scaleOut:
            UIView.animate(withDuration: duration, animations: {
                v.transform = CGAffineTransform(scaleX: scale!, y: scale!)
                v.alpha = 0
                v.layoutIfNeeded()
            }, completion: { _ in
                v.removeFromSuperview()
            })
        case .transitionIn:
            v.alpha = 0
            UIView.animate(withDuration: duration, delay: 0, options: .transitionCrossDissolve, animations: {
                v.alpha = 1
                v.layoutIfNeeded()
            }, completion: nil)
        case .transitionOut:
            UIView.animate(withDuration: duration, delay: 0, options: .transitionCrossDissolve, animations: {
                v.alpha = 0
                v.layoutIfNeeded()
            }, completion: { _ in
                v.removeFromSuperview()
            })
        case .transOut:
            UIView.animate(withDuration: duration, delay: 0, options: .transitionCrossDissolve, animations: {
                v.alpha = 0
                v.layoutIfNeeded()
            }, completion: nil)
        }
    }
    
    static func requireUserAtencion(on onView: UIView) {
        let animation = CABasicAnimation(keyPath: "position")
        animation.duration = 0.07
        animation.repeatCount = 2
        animation.autoreverses = true
        animation.fromValue = NSValue(cgPoint: CGPoint(x: onView.center.x - 10, y: onView.center.y))
        animation.toValue = NSValue(cgPoint: CGPoint(x: onView.center.x + 10, y: onView.center.y))
        onView.layer.add(animation, forKey: "position")
    }
}
