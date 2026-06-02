//
//  AdministrativeWingDetailTblCell.swift
//  NMC
//
//  Created by Kalpit Rathod on 30/06/23.
//

import UIKit

class AdministrativeWingDetailTblCell: UITableViewCell {

    @IBOutlet var lblName: UILabel!
    @IBOutlet var lblDesignation: UILabel!
    @IBOutlet var lblTelephone: UILabel!
    @IBOutlet var imgView: UIImageView!
    @IBOutlet var lblMobileNo: UILabel!
    @IBOutlet var lblEmail: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
