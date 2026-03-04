//
//  ChatCoordinator.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

final class ChatCoordinator: Coordinator {
    
    let navigationController: UINavigationController
    
    private let chatId: String

    init(navigationController: UINavigationController, chatId: String) {
        self.navigationController = navigationController
        self.chatId = chatId
    }

    func start() {
        let viewModel = ChatViewModel(chatId: chatId)
        let viewController = ChatViewController(viewModel: viewModel)
        navigationController.pushViewController(viewController, animated: true)
    }
}
