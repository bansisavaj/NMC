//
//  CheckStatusCell.swift
//  NMC
//
//  Created by bansi savaj on 13/07/23.
//

import UIKit

class CheckStatusCell: UITableViewCell {

    @IBOutlet var lblGrievanceId: UILabel!
    @IBOutlet var lblDate: UILabel!
    @IBOutlet var lblAddress: UILabel!
    @IBOutlet var lblSubject: UILabel!
    @IBOutlet var lblDescription: UILabel!
    @IBOutlet var lblStatus: UILabel!
    @IBOutlet var imgView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
