 //
//  Untitled.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

final class AppCoordinator: Coordinator {

    let navigationController: UINavigationController
    private var childCoordinators: [Coordinator] = []

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let chatListCoordinator = ChatListCoordinator(navigationController: navigationController)
        childCoordinators = [chatListCoordinator] 
        chatListCoordinator.start()
    }
}
