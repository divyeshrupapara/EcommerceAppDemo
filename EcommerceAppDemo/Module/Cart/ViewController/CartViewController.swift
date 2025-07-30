//
//  CartViewController.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 17/07/25.
//

import UIKit

class CartViewController: UIViewController {
    
    @IBOutlet weak var tblCart: UITableView!
    @IBOutlet weak var lblTotalPrice: UILabel!
    @IBOutlet weak var btnPlaceOrder: UIButton!
    @IBOutlet weak var lblNoItem: UILabel!
    @IBOutlet weak var txtCoupenCode: UITextField!
    @IBOutlet weak var btnApply: UIButton!
    @IBOutlet weak var lblActualPrice: UILabel!
    @IBOutlet weak var lblDiscountedPrice: UILabel!
    @IBOutlet weak var lblSGST: UILabel!
    @IBOutlet weak var lblCGST: UILabel!
    @IBOutlet weak var stackDiscount: UIStackView!
    @IBOutlet weak var stackCartTotal: UIStackView!
    
    var isCoupenApplieded : Bool = false
    var doubleTaxPrice : Double = 0.075
    var doubleDiscountCoupen : Double = 0.5
    var selectedCoupon: ClassCoupon?
    
    var arrCouponList = ClassCoupon.getCouponList().map{$0.strCouponCode}
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        stackDiscount.isHidden = true
        self.title = "Cart"
        
        if app.arrCart.count > 0 {
            lblTotalPrice.isHidden = false
            btnPlaceOrder.isHidden = false
            lblNoItem.isHidden = true
            stackCartTotal.isHidden = false
        }else {
            lblTotalPrice.isHidden = true
            btnPlaceOrder.isHidden = true
            lblNoItem.isHidden = false
            stackCartTotal.isHidden = true
        }
        
        calculateTotal()
        
        stackCartTotal.layer.cornerRadius = 10
        stackCartTotal.isLayoutMarginsRelativeArrangement = true
        stackCartTotal.layoutMargins = UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16)
        setPadding(textfield: [txtCoupenCode])
        viewStyle(textfield: [stackCartTotal, txtCoupenCode, btnPlaceOrder, btnApply])
        
        tblCart.register(UINib(nibName: "ProductTableViewCell", bundle : nil), forCellReuseIdentifier: "ProductTableViewCell")
        tblCart.reloadData()
    }
    
    func viewStyle(textfield: [UIView]){
        for item in textfield {
            item.viewStyle(cornerRadius: 8, borderWidth: 1, borderColor: .systemGray)
        }
    }
    
    func setPadding(textfield: [UITextField]){
        for item in textfield {
            item.setPadding(left: 10, right: 10)
        }
    }
    
    func calculateTotal(){
        var Total : Double = 0
        
        for item in app.arrCart{
            Total = Total + (Double(item.intProductQuantity ?? 1) * Double(item.floatProductPrice))
            
        }
        lblActualPrice.text = "\(Total)"
        
        var doubleDiscount : Double = Total
        
        if isCoupenApplieded, let code = txtCoupenCode.text?.uppercased() {
            stackDiscount.isHidden = false
            
            switch code {
            case "WELCOME10":
                doubleDiscount = Total * 0.90
            case "DISCOUNT20":
                doubleDiscount = Total * 0.80
            case "FESTIVE50":
                doubleDiscount = Total * 0.50
            case "OFF40":
                doubleDiscount = Total * 0.60
            case "SAVE20":
                doubleDiscount = Total * 0.80
            case "NEWUSER25":
                doubleDiscount = Total * 0.75
            case "SUMMER15":
                doubleDiscount = Total * 0.85
            case "TRY5":
                doubleDiscount = Total * 0.95
            case "SHOP75":
                doubleDiscount = Total * 0.25
            case "BIGSALE30":
                doubleDiscount = Total * 0.70
            case "EXTRA15":
                doubleDiscount = Total * 0.85
            default:
                doubleDiscount = Total
            }
            
            lblDiscountedPrice.text = "\(String(format: "%.2f", doubleDiscount))"
        }
        else {
            lblDiscountedPrice.text = "0.00"
            stackDiscount.isHidden = true
        }
        
        var doubleGST : Double = 0
        doubleGST += doubleDiscount * doubleTaxPrice
        lblCGST.text = String(format: "%.2f", doubleGST)
        lblSGST.text = String(format: "%.2f", doubleGST)
        
        Total = doubleDiscount + (doubleGST * 2)
        lblTotalPrice.text = "Total Price : \(String(format: "%.2f", Total))"
    }
    
    @IBAction func btnApplyClick(_ sender: Any) {
        
        guard let enteredCode = txtCoupenCode.text?.uppercased(), !enteredCode.isEmpty else {
            UIAlertController.showAlert(title: "Error", message: "Please enter a coupon code.", viewController: self)
            return
        }
        
        let validCouponCodes = arrCouponList.map { $0.uppercased() }
        
        if isCoupenApplieded {
            isCoupenApplieded = false
            txtCoupenCode.text = ""
            txtCoupenCode.isUserInteractionEnabled = true
            btnApply.setTitle("Apply", for: .normal)
        } else {
            if validCouponCodes.contains(enteredCode) {
                isCoupenApplieded = true
                txtCoupenCode.text = enteredCode
                txtCoupenCode.isUserInteractionEnabled = false
                btnApply.setTitle("Remove", for: .normal)
            } else {
                UIAlertController.showAlert(title: "Error", message: "Invalid Coupon", viewController: self)
            }
        }
        
        calculateTotal()
    }
    
    @IBAction func btnPlaceOrderClick(_ sender: Any) {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "AddressListViewController") as? AddressListViewController {
            self.navigationController?.pushViewController(pVC, animated: true)
        }
    }
    
}
