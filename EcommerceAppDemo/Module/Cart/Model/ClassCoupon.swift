
import Foundation

class ClassCoupon {
    var strCouponCode: String
    var doubleDiscountAmount: Double
    var discountType: DiscountType
    var isActive: Bool
    
    enum DiscountType {
        case percentage
        case fixedAmount
    }
    
    init(strCouponCode: String, doubleDiscountAmount: Double, discountType: DiscountType, isActive: Bool = true) {
        self.strCouponCode = strCouponCode
        self.doubleDiscountAmount = doubleDiscountAmount
        self.discountType = discountType
        self.isActive = isActive
    }
    
    class func getCouponList() -> [ClassCoupon] {
        return [
            ClassCoupon(strCouponCode: "WELCOME10", doubleDiscountAmount: 10, discountType: .percentage),
            ClassCoupon(strCouponCode: "FESTIVE50", doubleDiscountAmount: 50, discountType: .fixedAmount),
            ClassCoupon(strCouponCode: "SAVE20", doubleDiscountAmount: 20, discountType: .percentage),
            ClassCoupon(strCouponCode: "NEWUSER25", doubleDiscountAmount: 25, discountType: .fixedAmount),
            ClassCoupon(strCouponCode: "SUMMER15", doubleDiscountAmount: 15, discountType: .percentage),
            ClassCoupon(strCouponCode: "OFF100", doubleDiscountAmount: 100, discountType: .fixedAmount),
            ClassCoupon(strCouponCode: "TRY5", doubleDiscountAmount: 5, discountType: .percentage),
            ClassCoupon(strCouponCode: "SHOP75", doubleDiscountAmount: 75, discountType: .fixedAmount),
            ClassCoupon(strCouponCode: "BIGSALE30", doubleDiscountAmount: 30, discountType: .percentage),
            ClassCoupon(strCouponCode: "EXTRA20", doubleDiscountAmount: 20, discountType: .fixedAmount)
        ]
    }
}

