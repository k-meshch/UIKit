//
//  ImageLoader.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.12.2025.
//

import UIKit

protocol ImageLoaderProtocol {
    func loadImage(named name: String, completion: @escaping (UIImage?) -> Void)
}

final class ImageLoader: ImageLoaderProtocol {

    static let shared = ImageLoader()

    private let cache = NSCache<NSString, UIImage>()
    private let queue = DispatchQueue(label: "image.loader.queue", qos: .userInitiated)

    private init() {}

    func loadImage(named name: String, completion: @escaping (UIImage?) -> Void) {

        // checking cache
        if let cachedImage = cache.object(forKey: name as NSString) {
            completion(cachedImage)
            return
        }

        // async loading
        queue.async {
            let image = UIImage(named: name)

            if let image {
                self.cache.setObject(image, forKey: name as NSString)
            }

            DispatchQueue.main.async {
                completion(image)
            }
        }
    }
}
