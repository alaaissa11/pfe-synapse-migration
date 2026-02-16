//
//  UIImageViewExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 7/3/2022.
//

import UIKit

let imageCache = NSCache<AnyObject, AnyObject>()

extension UIImageView{
    

    public func imageFromUrl(urlString: String) {
        var task: URLSessionDataTask!
        image = nil
        if let task = task{
            task.cancel()
        }
        if let url = URL(string: urlString) {
            if let imageFromCache = imageCache.object(forKey: url.absoluteString as AnyObject) as? UIImage{
                self.image = imageFromCache
                return
            }
             task = URLSession.shared.dataTask(with: url) { data, response, error in
                guard let data = data, error == nil  else { return }
                DispatchQueue.main.async { /// execute on main thread
                    let imageToCache = UIImage(data: data)
                    imageCache.setObject(imageToCache ?? UIImage(), forKey: url.absoluteString as AnyObject)
                    self.image = imageToCache
                }
            }
            task.resume()
        }
    }
}

