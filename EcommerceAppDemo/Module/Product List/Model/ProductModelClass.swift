import Foundation

class ProductModelClass: Codable {
    var intProductId: Int = 0
    var strProductName: String = ""
    var strProductCategory: String = ""
    var floatProductPrice: Float = 0.0
    var intProductQuantity: Int?
    var strProductDescription: String = ""
    var strProductLargeDescription: String = ""
    var strProductImage: [String] = []
    var addFavouriteToWishlist: Bool?
    var objProductCategory : String = ""
    var categoryId: Int = 0
    
    init(strProductName: String, strProductCategory: String, floatProductPrice: Float, strProductDescription: String, strProductLargeDescription: String, strProductImage: [String], objProductCategory: String) {
        self.strProductName = strProductName
        self.strProductCategory = strProductCategory
        self.floatProductPrice = floatProductPrice
        self.strProductDescription = strProductDescription
        self.strProductLargeDescription = strProductLargeDescription
        self.strProductImage = strProductImage
        self.objProductCategory = objProductCategory
    }
    
    class func loadProductDataFromJSON() -> [ProductModelClass] {
        guard let filePath = Bundle.main.url(forResource: "ProductData", withExtension: "json") else {
            print("No json file found..")
            return []
        }
        do {
            let data = try Data(contentsOf: filePath)
            let decoder = JSONDecoder()
            let arrProductData = try decoder.decode([ProductModelClass].self, from: data)
            return arrProductData
        }catch {
            print(error.localizedDescription)
        }
        return []
    }
    
    class func convertToDictionary<T: Encodable>(_ object: [T]) -> [[String: Any]]? {
        do {
            let data = try JSONEncoder().encode(object)
            let json = try JSONSerialization.jsonObject(with: data, options: [])
            return json as? [[String: Any]]
        } catch {
            print("Error: \(error)")
            return nil
        }
    }
    
    class func convertFromDictionary<T: Decodable>(_ dictArray: [[String: Any]]) -> [T]? {
        do {
            let data = try JSONSerialization.data(withJSONObject: dictArray, options: [])
            let decodedObjects = try JSONDecoder().decode([T].self, from: data)
            return decodedObjects
        } catch {
            print("Error decoding from dictionary: \(error)")
            return nil
        }
    }
}

class CategoryModel : Codable {
    
    var categoryId: Int = 0
    var categoryName: String = ""
    var categoryDisplayName: String = ""
    
    class func loadCategoryDataFromJSON() -> [CategoryModel] {
        guard let filePath = Bundle.main.url(forResource: "CategoryData", withExtension: "json") else {
            print("No json file found..")
            return []
        }
        do {
            let data = try Data(contentsOf: filePath)
            let decoder = JSONDecoder()
            let arrCategory = try decoder.decode([CategoryModel].self, from: data)
            return arrCategory
        }catch {
            print(error.localizedDescription)
        }
        return []
    }
}

//enum ProductCategory: String, CaseIterable {
//    case all = "All"
//    case iphone16 = "iphone 16"
//    case iphone15 = "iphone 15"
//    case iphone14 = "iphone 14"
//    case iphone13 = "iphone 13"
//    case iphone12 = "iphone 12"
//    case iphone11 = "iphone 11"
//    case iphoneX = "iphone X"
////    case iphone10 = "iphone 10"
////    case iphone9 = "iphone 9"
//    case iphone8 = "iphone 8"
//    case iphone7 = "iphone 7"
//    case iphone6 = "iphone 6"
//    case iphone5 = "iphone 5"
//    case iphone4 = "iphone 4"
//    case iphone3 = "iphone 3"
////    case iphone2 = "iphone 2"
//    case iphone1 = "iphone 1"
//
//}
