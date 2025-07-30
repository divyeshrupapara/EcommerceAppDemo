
import UIKit

class ProductTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imgProduct: UIImageView!
    @IBOutlet weak var lblProductName: UILabel!
    @IBOutlet weak var lblProductCategory: UILabel!
    @IBOutlet weak var lblProductPrice: UILabel!
    @IBOutlet weak var lblProductDescription: UILabel!
    @IBOutlet weak var lblQty: UILabel!
    @IBOutlet weak var btnAddToCart: UIButton!
    @IBOutlet weak var btnHeart: UIButton!
    @IBOutlet weak var stepper: UIStepper!
    @IBOutlet weak var btnRemoveCartProduct: UIButton!
    
    var objWishlistFavourite : ProductModelClass?
    var onShowAlert: (() -> Void)?
    var onAddUpdateQty: (() -> Void)?
    var onupdatebadge:(()->Void)?
    var RemoveCartProduct: (() -> Void)?
    var btnDeleteWishlistClick: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        btnHeart.setImage(UIImage(systemName: "heart"), for: .normal)
        viewStyle(textfield: [btnAddToCart])
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func viewStyle(textfield: [UIView]){
        for item in textfield {
            item.viewStyle(cornerRadius: 8, borderWidth: 1, borderColor: .systemGray)
        }
    }
    
    @IBAction func stepperClick(_ sender: Any) {
        objWishlistFavourite?.intProductQuantity = Int(stepper.value)
        lblQty.text = "Qty : \(objWishlistFavourite?.intProductQuantity ?? 1)"
        onAddUpdateQty?()
    }
    
    @IBAction func btnHeartClick(_ sender: UIButton) {
        
        objWishlistFavourite?.addFavouriteToWishlist = !(objWishlistFavourite?.addFavouriteToWishlist ?? false)
        
        setImage()
        
        if let index = app.arrWishList.firstIndex(where: {$0.intProductId == objWishlistFavourite?.intProductId}){
            app.arrWishList.remove(at: index)
        } else {
            app.arrWishList.append(objWishlistFavourite!)
        }
        btnDeleteWishlistClick?()
        
    }
    
    @IBAction func addToCartClick(_ sender: Any) {
        
        if let obj = objWishlistFavourite{
            checkProduct(objProductToAdd: obj)
        }
        
        onShowAlert?()
        onupdatebadge?()
    }
    
    @IBAction func btnRemoveCartProductClick(_ sender: Any) {
        RemoveCartProduct?()
    }
    
    func configureCell(product: ProductModelClass) {
        self.lblProductName.text = product.strProductName
        self.lblProductCategory.text = product.strProductCategory
        self.lblProductPrice.text = "\(product.floatProductPrice)"
        self.lblProductDescription.text = product.strProductDescription
        self.imgProduct.image = UIImage(named : product.strProductImage[0])
        self.lblQty.text = "Qty : \(product.intProductQuantity ?? 1)"
        self.stepper.value = Double(product.intProductQuantity ?? 1)
        setImage()
        btnRemoveCartProduct.isHidden = true
    }
    
    func configureCellForCart(product: ProductModelClass) {
        self.lblProductName.text = product.strProductName
        self.lblProductCategory.text = product.strProductCategory
        self.lblProductPrice.text = "\(product.floatProductPrice)"
        self.lblProductDescription.text = product.strProductDescription
        self.imgProduct.image = UIImage(named : product.strProductImage[0])
        self.lblQty.text = "Qty : \(product.intProductQuantity ?? 1)"
        self.stepper.value = Double(product.intProductQuantity ?? 1)
        
        setImage()
        btnAddToCart.isHidden = true
        btnRemoveCartProduct.isHidden = false
        btnHeart.isHidden = true
        lblProductDescription.isHidden = true
    }
    
    func setImage(){
        let imageName = (objWishlistFavourite?.addFavouriteToWishlist ?? false) ? "heart.fill" : "heart"
        btnHeart.setImage(UIImage(systemName: imageName), for: .normal)
    }
}

func checkProduct(objProductToAdd: ProductModelClass) {
    var isItemAlreadyAdded: Bool = false
    
    for item in app.arrCart {
        if item.strProductName == objProductToAdd.strProductName {
            let currentQty = item.intProductQuantity ?? 0
            let addedQty = objProductToAdd.intProductQuantity ?? 1
            item.intProductQuantity = currentQty + addedQty
            isItemAlreadyAdded = true
            break
        }
    }
    
    if !isItemAlreadyAdded {
        let objProductModel = ProductModelClass(
            strProductName: objProductToAdd.strProductName,
            strProductCategory: objProductToAdd.strProductCategory,
            floatProductPrice: objProductToAdd.floatProductPrice,
            strProductDescription: objProductToAdd.strProductDescription,
            strProductLargeDescription: objProductToAdd.strProductLargeDescription,
            strProductImage: objProductToAdd.strProductImage,
            objProductCategory: objProductToAdd.objProductCategory
        )
        objProductModel.intProductQuantity = objProductToAdd.intProductQuantity ?? 1
        app.arrCart.append(objProductModel)
    }
}

