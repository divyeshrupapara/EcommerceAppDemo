//
//  ReviewTableViewCell.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 26/07/25.
//

import UIKit

class ReviewTableViewCell: UITableViewCell {

    @IBOutlet weak var imgProfilePhoto: UIImageView!
    @IBOutlet weak var lblReviewerName: UILabel!
    @IBOutlet weak var lblReviewDate: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblComment: UILabel!
    @IBOutlet weak var stackStarRating: UIStackView!
    override func awakeFromNib() {
        super.awakeFromNib()
        imgProfilePhoto.layer.cornerRadius = imgProfilePhoto.frame.size.width / 2
        imgProfilePhoto.clipsToBounds = true
        imgProfilePhoto.layer.borderWidth = 1
        imgProfilePhoto.layer.borderColor = UIColor.lightGray.cgColor
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configreviewcell(review: ClassReview) {
        lblReviewerName.text = review.strReviewName
        lblComment.text = review.strReviewComments
        lblRating.text = "\(review.intReviewPoint)"
        imgProfilePhoto.image = UIImage(named: review.imgReview)
        lblReviewDate.text = "\(review.timestamp.timeAgoDisplay())"
        fillStars(for: review.intReviewPoint, in: stackStarRating)

    }
    
    func fillStars(for rating: Int, in stackView: UIStackView) {
        for (index, view) in stackView.arrangedSubviews.enumerated() {
            if let imageView = view as? UIImageView {
                if index < rating {
                    imageView.image = UIImage(systemName: "star.fill") // Filled star
                    imageView.tintColor = .systemYellow
                } else {
                    imageView.image = UIImage(systemName: "star") // Empty star
                    imageView.tintColor = .systemGray
                }
            }
        }
    }
    
}
