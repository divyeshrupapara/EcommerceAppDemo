
import UIKit

class ProductDetailViewController: UIViewController {
    
    @IBOutlet weak var tblReview: UITableView!
    @IBOutlet weak var segment: UISegmentedControl!
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var lblProductDetailName: UILabel!
    @IBOutlet weak var lblProductDetailCategory: UILabel!
    @IBOutlet weak var lblProductDetailPrice: UILabel!
    @IBOutlet weak var lblProductDetailDescription: UILabel!
    @IBOutlet weak var lblQty: UILabel!
    @IBOutlet weak var btnAddToCartProductDetail: UIButton!
    @IBOutlet weak var stepper: UIStepper!
    @IBOutlet weak var indicatorLoading: UIActivityIndicatorView!
    @IBOutlet weak var CollectionvViewProductDetail: UICollectionView!
    
    var product : ProductModelClass?
    
    var arrImg : [String] = []
    
    var arrReview = ClassReview.generateDummyReviews()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationController?.isNavigationBarHidden = false
        self.navigationItem.hidesBackButton = false
        self.title = product?.strProductName
        self.lblProductDetailName.text = product?.strProductName
        self.lblProductDetailCategory.text = product?.strProductCategory
        self.lblProductDetailPrice.text = "\(product?.floatProductPrice ?? 0.0)"
        self.lblProductDetailDescription.text = product?.strProductLargeDescription
        self.lblQty.text = "Qty : \(product?.intProductQuantity ?? 1)"
        
        viewStyle(textfield: [btnAddToCartProductDetail])
        
        if let productImages  = self.product?.strProductImage{
            self.arrImg = productImages
            self.CollectionvViewProductDetail.reloadData()
        }
        
        contentView.isHidden = true
        tblReview.isHidden = true
        indicatorLoading.startAnimating()
        indicatorLoading.isHidden = false
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.indicatorLoading.stopAnimating()
            self.indicatorLoading.isHidden = true
            self.contentView.isHidden = false
            self.tblReview.isHidden = false
        }
        
        let font = UIFont.systemFont(ofSize: 14, weight: .bold)
        
        let normalAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.buttonBackGround,
            .font: font
        ]
        
        let selectedAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.white,
            .font: font
        ]
        
        segment.setTitleTextAttributes(normalAttributes, for: .normal)
        segment.setTitleTextAttributes(selectedAttributes, for: .selected)
        
        CollectionvViewProductDetail.register(UINib(nibName: "ProductDetailCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductDetailCollectionViewCell")
        
        tblReview.register(UINib(nibName: "ReviewTableViewCell", bundle: nil), forCellReuseIdentifier: "ReviewTableViewCell")
        tblReview.isHidden = true
        
    }
    
    func viewStyle(textfield: [UIView]){
        for item in textfield {
            item.viewStyle(cornerRadius: 8, borderWidth: 1, borderColor: .systemGray)
        }
    }
    
    @IBAction func segmentValueChanged(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0{
            contentView.isHidden = false
            tblReview.isHidden = true
        }else if sender.selectedSegmentIndex == 1{
            contentView.isHidden = true
            tblReview.isHidden = false
        }
    }
    
    @IBAction func stepperClick(_ sender: Any) {
        product?.intProductQuantity = Int(stepper.value)
        lblQty.text = "Qty : \(product?.intProductQuantity ?? 1)"
    }
    
    @IBAction func btnAddToCartProductDetailClick(_ sender: Any) {
        if let obj = product{
            
            checkProduct(objProductToAdd: obj)
        }
        
        UIAlertController.showAlert(title: "Success", message: "Product added to cart.", viewController: self)
    }
    
}
