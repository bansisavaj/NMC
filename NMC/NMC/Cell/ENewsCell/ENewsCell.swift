//
//  ENewsCell.swift
//  NMC
//
//  Created by Kalpit Rathod on 03/07/23.
//

import UIKit

class ENewsCell: UITableViewCell {

    @IBOutlet var imgView: UIImageView!
    @IBOutlet var lblEdition: UILabel!
    @IBOutlet var lblDate: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
