//
//  Coordinator.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 26.12.2025.
//

import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get }
    func start()
}
