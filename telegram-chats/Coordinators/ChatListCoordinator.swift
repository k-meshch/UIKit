//
//  ChatListCoordinator.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

final class ChatListCoordinator: Coordinator, ChatListViewControllerDelegate {

    let navigationController: UINavigationController
    private var childCoordinators: [Coordinator] = [] //added

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let viewModel = ChatListViewModel()
        let viewController = ChatListViewController(viewModel: viewModel)

        viewController.delegate = self

        navigationController.pushViewController(viewController, animated: false)
    }

    // MARK: - ChatListViewControllerDelegate

    func didSelectChat(chatId: String) {
        let chatCoordinator = ChatCoordinator(
            navigationController: navigationController,
            chatId: chatId
        )
        
        childCoordinators.append(chatCoordinator) //added
        chatCoordinator.start()
    }
}
