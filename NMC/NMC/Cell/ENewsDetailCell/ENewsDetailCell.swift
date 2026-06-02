//
//  ENewsDetailCell.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class ENewsDetailCell: UITableViewCell {

    @IBOutlet var lblTitle: UILabel!
    @IBOutlet var lblDate: UILabel!
    @IBOutlet var imgView: UIImageView!
    @IBOutlet var lblEditionDesc: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
