//
//  ClassAddress.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 18/07/25.
//

import Foundation

class ClassAddress : NSObject {
    var strFirstName : String = ""
    var strLastName : String = ""
    var strEmail : String = ""
    var intMobileNo : Int = 0
    var intDob : Int = 0
    var strState : String = ""
    var strCity : String = ""
    var strAddressLine1 : String = ""
    var strAddressLine2 : String = ""
    var intPincode : Int = 0
    
    init(strFirstName: String, strLastName: String, strEmail: String, intMobileNo: Int, intDob: Int, strState: String, strCity: String, strAddressLine1: String, strAddressLine2: String, intPincode: Int) {
        self.strFirstName = strFirstName
        self.strLastName = strLastName
        self.strEmail = strEmail
        self.intMobileNo = intMobileNo
        self.intDob = intDob
        self.strState = strState
        self.strCity = strCity
        self.strAddressLine1 = strAddressLine1
        self.strAddressLine2 = strAddressLine2
        self.intPincode = intPincode
    }
    
}

var arrAddress : [ClassAddress] = []
