//
//  URLSession.swift
//  EcommerceAppDemo
//
//  Created by Divyesh Rupapara on 23/07/25.
//
//  Product API : https://mocki.io/v1/eb5c6f0d-a306-499d-9ed5-822cdb007e27
//  Category API : https://mocki.io/v1/7a791441-6f53-41db-b243-961b8f14ebd5
import Foundation

class APICalls {
    class func fetchData<T: Codable>(from urlString: String, decodeTo type: T.Type, completion: @escaping (_ result: [T]) -> Void) {
        guard let url = URL(string: urlString) else {
            print("Invalid URL string.")
            completion([])
            return
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        
        let task = URLSession.shared.dataTask(with: urlRequest) { data, response, error in
            if let error = error {
                print("Request error: \(error.localizedDescription)")
                completion([])
                return
            }
            
            guard let data = data else {
                print("No data received.")
                completion([])
                return
            }
            
            do {
                let decodedData = try JSONDecoder().decode([T].self, from: data)
                completion(decodedData)
            } catch {
                print("Decoding failed: \(error.localizedDescription)")
                if let rawJSON = String(data: data, encoding: .utf8) {
                    print("Raw response:\n\(rawJSON)")
                }
                completion([])
            }
        }
        
        task.resume()
    }
}

extension String {
    /// Returns a percent-encoded string that's safe to use in URL queries.
    var urlEncoded: String? {
        return self.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
    }
}
