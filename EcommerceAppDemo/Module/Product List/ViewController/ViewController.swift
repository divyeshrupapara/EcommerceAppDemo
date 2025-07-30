
import UIKit

class ViewController: UIViewController {
    var arrProductData : [ProductModelClass] = []
    var arrProductDataFilter : [ProductModelClass] = []
    var arrForCategory : [CategoryModel] = []
    
    @IBOutlet weak var lblSearch: UITextField!
    @IBOutlet weak var tblProductData: UITableView!
    @IBOutlet weak var lblNoItem: UILabel!
    @IBOutlet weak var CollectionView: UICollectionView!
    var indexSelectedCategory : Int = 0
    var objNavigateWishlist : PageType = .ProductList
    @IBOutlet weak var heightForTextField: NSLayoutConstraint!
    @IBOutlet weak var heightForCollectionView: NSLayoutConstraint!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let btnSetting = UIButton(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        btnSetting.setBackgroundImage(UIImage(systemName: "gear"), for: .normal)
        btnSetting.addTarget(self, action: #selector(btnSettingAction), for: .touchUpInside)
        btnSetting.tintColor = .buttonBackGround
        
        let btnCart = UIButton(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        btnCart.setBackgroundImage(UIImage(systemName: "cart"), for: .normal)
        btnCart.addTarget(self, action: #selector(btnCartAction), for: .touchUpInside)
        btnCart.tintColor = .buttonBackGround
        
        let lblQuantity = UILabel(frame: CGRect(x: 18, y: -5, width: 18, height: 18))
        lblQuantity.text = "0"
        lblQuantity.textColor = .white
        lblQuantity.backgroundColor = .systemRed
        lblQuantity.font = UIFont.systemFont(ofSize: 12, weight: .bold)
        lblQuantity.textAlignment = .center
        lblQuantity.layer.cornerRadius = 9
        lblQuantity.clipsToBounds = true
        lblQuantity.tag = 1001
        btnCart.addSubview(lblQuantity)
        
        let cartBarButton = UIBarButtonItem(customView: btnCart)
        self.navigationItem.rightBarButtonItem = cartBarButton
        
        
        if objNavigateWishlist == .Wishlist{
            self.title = "Wishlist"
            heightForCollectionView.constant = 0
            btnCart.isHidden = true
        }else {
            self.title = "Product List"
            
            APICalls.fetchData(
                from: "https://mocki.io/v1/eb5c6f0d-a306-499d-9ed5-822cdb007e27",
                decodeTo: ProductModelClass.self
            ) {products in
                DispatchQueue.main.async {
                    self.arrProductData = products
                    self.arrProductDataFilter = products
                    self.updateWishListData()
                    self.tblProductData.reloadData()
                }
            }
            
            APICalls.fetchData(
                from: "https://mocki.io/v1/7a791441-6f53-41db-b243-961b8f14ebd5",
                decodeTo: CategoryModel.self
            ) {categories in
                DispatchQueue.main.async {
                    self.arrForCategory = categories
                    self.CollectionView.reloadData()
                }
            }
            
            self.navigationController?.isNavigationBarHidden = false
            self.navigationItem.hidesBackButton = true
            self.navigationItem.rightBarButtonItems =  [UIBarButtonItem(customView: btnSetting), UIBarButtonItem(customView: btnCart)]
        }
        
        
        tblProductData.register(UINib(nibName: "ProductTableViewCell", bundle : nil), forCellReuseIdentifier: "ProductTableViewCell")
        
        CollectionView.register(UINib(nibName: "ProductCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductCollectionViewCell")
        
        viewStyle(textfield : [lblSearch])
    }
    
    func updateWishListData() {
        for item in arrProductData{
            if app.arrWishList.firstIndex(where: { $0.intProductId == item.intProductId}) != nil{
                item.addFavouriteToWishlist = true
            }else {
                item.addFavouriteToWishlist = false
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if objNavigateWishlist == .Wishlist {
            lblNoItem.text = "Wishlist is Empty"
            if arrProductDataFilter.count == 0 {
                tblProductData.isHidden = true
                lblNoItem.isHidden = false
            } else {
                tblProductData.isHidden = false
                lblNoItem.isHidden = true
            }
        } else {
            updateWishListData()
            lblNoItem.text = "Product is Empty"
            lblNoItem.isHidden = true
        }
        
        tblProductData.reloadData()
        updateCartQuantity()
    }
    
    func viewStyle(textfield: [UIView]){
        for item in textfield {
            item.viewStyle(cornerRadius: 8, borderWidth: 1, borderColor: .systemGray)
        }
    }
    
    @objc func btnSettingAction() {
        self.view.endEditing(true)
        
        let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "SettingViewController") as? SettingViewController {
            pVC.arrProductList = self.arrProductData
            self.navigationController?.pushViewController(pVC, animated: true)
        }
        
    }
    
    @objc func btnCartAction() {
        self.view.endEditing(true)
        
        let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "CartViewController") as? CartViewController {
            self.navigationController?.pushViewController(pVC, animated: true)
        }
        
    }
    
    func updateQuantity(){
        var Total : Double = 0
        for item in app.arrCart{
            Total = Total + (Double(item.intProductQuantity ?? 1) * Double(item.floatProductPrice))
        }
    }
    
    func updateCartQuantity() {
        var totalQuantity = 0
        var totalAmount: Double = 0
        
        for item in app.arrCart {
            totalQuantity += item.intProductQuantity ?? 1
            totalAmount += Double(item.intProductQuantity ?? 1) * Double(item.floatProductPrice)
        }
        
        if let btnCart = self.navigationItem.rightBarButtonItems?.last?.customView as? UIButton,
           let lblQuantity = btnCart.viewWithTag(1001) as? UILabel {
            lblQuantity.text = "\(totalQuantity)"
            lblQuantity.isHidden = totalQuantity == 0
        }
    }
}

