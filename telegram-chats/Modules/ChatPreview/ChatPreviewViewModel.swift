//
//  ChatPreviewViewModel.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

//import Foundation
//
//final class ChatPreviewViewModel {
//
//    struct Header {
//        let title: String
//        let status: String
//        let avatarImageName: String
//    }
//
//    private let chatId: String
//    private let chatService: ChatService
//
//    var onHeaderUpdated: ((Header) -> Void)?
//    var onMessagesUpdated: (([Message]) -> Void)?
//
//    private(set) var messages: [Message] = [] {
//        didSet { onMessagesUpdated?(messages) }
//    }
//
//    init(chatId: String, chatService: ChatService = .shared) {
//        self.chatId = chatId
//        self.chatService = chatService
//    }
//
//    func load() {
//        if let chat = chatService.chat(with: chatId) {
//            onHeaderUpdated?(
//                Header(
//                    title: chat.title,
//                    status: "last seen recently",
//                    avatarImageName: chat.avatarImageName
//                )
//            )
//        } else {
//            onHeaderUpdated?(
//                Header(
//                    title: "Chat",
//                    status: "last seen recently",
//                    avatarImageName: ""
//                )
//            )
//        }
//
//        messages = chatService.messages(for: chatId)
//    }
//}
