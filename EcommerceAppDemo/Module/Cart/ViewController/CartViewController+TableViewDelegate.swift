//
//  CartViewController+TableViewDelegate.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 17/07/25.
//

import UIKit

extension CartViewController : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return app.arrCart.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : ProductTableViewCell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        cell.objWishlistFavourite = app.arrCart[indexPath.row]
        cell.configureCellForCart(product: app.arrCart[indexPath.row])
        cell.onAddUpdateQty = {
            self.calculateTotal()
        }
        cell.RemoveCartProduct = {
            app.arrCart.remove(at: indexPath.row)
            self.lblNoItem.isHidden = !app.arrCart.isEmpty
            self.stackCartTotal.isHidden = app.arrCart.isEmpty
            self.calculateTotal()
            self.tblCart.reloadData()
        }
        return cell
    }
}
