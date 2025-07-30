
import UIKit

extension ViewController : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrProductDataFilter.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : ProductTableViewCell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        cell.objWishlistFavourite = arrProductDataFilter[indexPath.row]
        cell.configureCell(product: arrProductDataFilter[indexPath.row])
        
        cell.onShowAlert = {
            UIAlertController.showAlert(
                title: "Success",
                message: "Product added to cart.",
                viewController: self
            )
        }
        
        cell.onupdatebadge = {
            self.updateCartQuantity()
        }
        
        cell.RemoveCartProduct = {
            app.arrCart.remove(at: indexPath.row)
            self.tblProductData.reloadData()
        }
        
        let product = arrProductDataFilter[indexPath.row]
        cell.objWishlistFavourite = product
        cell.configureCell(product: product)
        
        if objNavigateWishlist == .Wishlist {
            cell.btnDeleteWishlistClick = {
                if let indexInAppWishlist = app.arrWishList.firstIndex(where: { $0.intProductId == product.intProductId }) {
                    app.arrWishList.remove(at: indexInAppWishlist)
                }
                self.arrProductDataFilter.remove(at: indexPath.row)
                self.tblProductData.reloadData()
                self.lblNoItem.isHidden = !self.arrProductDataFilter.isEmpty
            }
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "ProductDetailViewController") as? ProductDetailViewController{
            pVC.product = arrProductDataFilter[indexPath.row]
            self.navigationController?.pushViewController(pVC, animated: true)
        }
    }
}

extension ViewController: UITextFieldDelegate {
    func textFieldDidChangeSelection(_ textField: UITextField) {
        let searchText = textField.text ?? ""
        
        // Category ID of the selected category
        let selectedCategoryId = indexSelectedCategory
        
        arrProductDataFilter = arrProductData.filter { product in
            let matchesCategory = (selectedCategoryId == 0) || (product.categoryId == selectedCategoryId)
            let matchesSearch = searchText.isEmpty || product.strProductName.lowercased().contains(searchText.lowercased())
            return matchesCategory && matchesSearch
        }
        if objNavigateWishlist == .Wishlist {
            if arrProductDataFilter.count == 0 {
                lblNoItem.text = "No Product in wishlist"
            }
        } else {
            lblNoItem.text = "No Product found"
        }
        
        lblNoItem.isHidden = !arrProductDataFilter.isEmpty
        tblProductData.reloadData()
    }
}


extension ViewController : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrForCategory.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell : ProductCollectionViewCell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductCollectionViewCell", for: indexPath) as! ProductCollectionViewCell
        
        let currentCategory = arrForCategory[indexPath.item]
        cell.lblCategory.text = currentCategory.categoryDisplayName
        cell.viewMain.backgroundColor = indexSelectedCategory == currentCategory.categoryId ? .buttonBackGround : .buttonText
        cell.lblCategory.textColor = indexSelectedCategory == currentCategory.categoryId ? .buttonText : .buttonBackGround
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 130, height: 50)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        indexSelectedCategory = arrForCategory[indexPath.item].categoryId
        
        collectionView.reloadData()
        
        let selectedCategory = arrForCategory[indexPath.item].categoryId
        
        if selectedCategory == 0 {
            arrProductDataFilter = arrProductData
        } else {
            arrProductDataFilter = arrProductData.filter {
                $0.categoryId == indexSelectedCategory
            }
        }
        tblProductData.reloadData()
    }
}
