//
//  ChatServiceProtocol.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 30.12.2025.
//

import Foundation

protocol ChatServiceProtocol {
    func fetchChat(chatId: String) -> Chat?
    func fetchMessages(chatId: String) -> [Message]
    func sendMessage(text: String, chatId: String)
}
