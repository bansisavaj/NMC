//
//  NotificationCell.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class NotificationCell: UITableViewCell {
    
    @IBOutlet var lblTitle: UILabel!
    @IBOutlet var lblMsg: UILabel!
    @IBOutlet var lblDateTime: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
