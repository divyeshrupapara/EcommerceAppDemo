//
//  ClassReview.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 27/07/25.
//

import Foundation

import UIKit

class ClassReview {
    var intReviewId: Int = 0
    var strReviewName: String
    var strReviewComments: String
    var intReviewPoint: Int
    var imgReview: String
    var timestamp: Date
    
    init(intReviewId: Int, strReviewName: String, strReviewComments: String, intReviewPoint: Int, imgReview: String, timestamp: Date) {
        self.intReviewId = intReviewId
        self.strReviewName = strReviewName
        self.strReviewComments = strReviewComments
        self.intReviewPoint = intReviewPoint
        self.imgReview = imgReview
        self.timestamp = timestamp
    }
    
    class func generateDummyReviews() -> [ClassReview] {
        return [
            ClassReview(intReviewId: 1, strReviewName: "Amit Patel", strReviewComments: "Great quality and fast delivery!", intReviewPoint: 5, imgReview: "person1", timestamp: Date(timeIntervalSinceNow: -3600)),
            ClassReview(intReviewId: 2, strReviewName: "Sneha R.", strReviewComments: "Product is good, but packaging could be better.", intReviewPoint: 4, imgReview: "person2", timestamp: Date(timeIntervalSinceNow: -86400)),
            ClassReview(intReviewId: 3, strReviewName: "Ravi Kumar", strReviewComments: "Not satisfied with the product.", intReviewPoint: 2, imgReview: "person3", timestamp: Date(timeIntervalSinceNow: -172800)),
            ClassReview(intReviewId: 4, strReviewName: "Priya Sharma", strReviewComments: "Amazing experience, totally worth it!", intReviewPoint: 5, imgReview: "person4", timestamp: Date(timeIntervalSinceNow: -300000)),
            ClassReview(intReviewId: 5, strReviewName: "John D.", strReviewComments: "Okay for the price.", intReviewPoint: 3, imgReview: "person5", timestamp: Date(timeIntervalSinceNow: -604800))
        ]
    }
}

extension Date {
    func timeAgoDisplay() -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: self, relativeTo: Date())
    }
}
