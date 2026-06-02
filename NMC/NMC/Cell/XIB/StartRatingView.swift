//
//  RecentDesignPopup.swift
//  QMaker.ly
//
//  Created by Bansi Savaj on 23/04/22.
//

import UIKit
import Cosmos
import DropDown

protocol StartRatingViewDelegate {
    func dismissPopup()
//    func didTouchCosmos(rating: Double)
//    func didFinishTouchingCosmos(rating: Double)

}

class StartRatingView: UIView {


    public static let sharedInstance = StartRatingView()

    @IBOutlet var contentView: UIView!
    @IBOutlet weak var viewBG: UIView!
    @IBOutlet var lblRefNo: UILabel!
    @IBOutlet var lblCompName: UILabel!
    @IBOutlet var ratingView: CosmosView!
    @IBOutlet var txtSelectDesc: UITextField!
    @IBOutlet var viewSelectDesc: UIView!
    @IBOutlet var txtFeedback: UITextField!
    @IBOutlet var viewFeedback: UIView!

    //MARK:- Properties
    var delegate: StartRatingViewDelegate? = nil
    var vc = MainVC()
    var viewModel = MainViewModel()
    var dropdDown = DropDown()

    //MARK:- Life Cycle
    override init(frame: CGRect) {
        super.init(frame: frame)

    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)

    }

    func showPopup(viewModel: MainViewModel, parentview:UIView, vc: MainVC, delegate: StartRatingViewDelegate,  frame: CGRect ) {
        self.delegate = delegate
        self.show(parentview: parentview,frame: frame)
        self.configureView(nibName: "StartRatingView", frame: frame)
        self.vc = vc
        self.viewModel = viewModel
        self.lblRefNo.text = "Reference No: " + "\(self.viewModel.currentFeedback.grievanceID)"
        self.lblCompName.text = "Complaint Name: " + "\(self.viewModel.currentFeedback.compDesc)"
        self.txtFeedback.text = ""
        self.txtSelectDesc.text = "-Select-"
        self.ratingView.didTouchCosmos = { rating in
            self.viewSelectDesc.isHidden = true

            if rating <= 3 {
                let params = ["feedback_id": rating]

                self.viewModel.getFeedbackSubOptionsGrievances(with: params) { isSucceed in
                    if isSucceed {
                        self.viewModel.arrDropDownString.removeAll()
                        self.viewSelectDesc.isHidden = false

                        for item in self.self.viewModel.feedbackSubOptions {
                            self.viewModel.arrDropDownString.append(item.description)
                        }
                    }
                }
            } else {
                self.viewModel.selectedDropDownId = "0"
            }
        }
        self.ratingView.didFinishTouchingCosmos = { rating in
//            self.delegate?.didFinishTouchingCosmos(rating: rating)
        }
    }

    func hide(duration:TimeInterval=0.1) {
        UIView.animate(withDuration: 0.2) {
            self.layoutIfNeeded()
        }
        Animations.transitionOut.performAnimation(forView:self, duration: duration)

    }

    private func show(parentview:UIView, frame: CGRect) {

        self.AddSubViewtoParentViewWithRect(parentview: parentview, subview: self,frame: frame)
        Animations.transitionIn.performAnimation(forView: self, duration: 0.1)

    }
    
    func setBorderColor() {
        txtSelectDesc.layer.borderWidth = 1
        txtSelectDesc.layer.borderColor = UIColor.lightGray.cgColor
    }

    //MARK: - Actions
    @IBAction func onClick_dismissBtn(_ sender: UIButton) {
        self.delegate?.dismissPopup()
//        self.hide()
    }
    @IBAction func btnSelectDescAction(_ sender: UIButton) {
        self.setDropdown()
    }
    @IBAction func btnSubmitAction(_ sender: UIButton) {
        let param = ["imei_no": CurrentUser.mobileNumber,
                     "generic_id": self.viewModel.currentFeedback.grievanceID,
                     "rating_no": self.ratingView.rating,
                     "sub_option_id": self.viewModel.selectedDropDownId,
                     "comment_desc": self.txtFeedback.text ?? "",
                     "ulbid": "250",
        ] as [String : Any]
        self.viewModel.getFeedbackSubmitGrievances(with: param) { isSucceed in
            if isSucceed {
                self.hide()
                presentToastViewController(message: "Rating updated successfully")

                delay(durationInSeconds: 0.1) {
                    
                    if self.viewModel.feedbackPendingGrievances.count > 0 {
                        self.vc.getFeedbackPendingGrievances()
                    }
                }
            }
        }
    }
    
}

//MARK:- Helpers
extension StartRatingView {
    
    fileprivate func configureView(nibName name: String, frame: CGRect) {
        if contentView != nil {
            contentView.removeFromSuperview()
        }
        contentView = configureNib(nibName: name)
        
        var rect = frame
        rect.origin.x = 0
        rect.origin.y = 0
        contentView.frame = rect
        contentView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(contentView)
    }
    
    private func configureNib(nibName name: String) -> UIView {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: name, bundle: bundle)
        let view = nib.instantiate(withOwner: self, options: nil)[0] as! UIView
        return view
    }
    func setDropdown() {
        self.vc.setCustomWidthDropDown(dropDown: self.dropdDown, view: self.txtSelectDesc, selectionCloser: { index, item in
            self.txtSelectDesc.text = item
//            self.txtAddress.text = ""
//            self.searchedCity = item
//            self.mapChanged = false
//            RegisterData.addressType = "2"
//            self.location(searchedString: item)
            self.viewModel.selectedDropDownId = self.viewModel.feedbackSubOptions[index].subOptionID
            self.setBorderColor()
        }, arrData: self.viewModel.arrDropDownString)
    }
}
func delay(durationInSeconds seconds: Double, completion: @escaping () -> ()) {
    DispatchQueue.main.asyncAfter(deadline: .now() + seconds, execute: completion)
}
