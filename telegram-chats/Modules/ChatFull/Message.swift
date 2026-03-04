//
//  Message.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

// model for 1 message in a chat
import Foundation

struct Message {
    let id: String
    let chatId: String
    let text: String
    let date: Date
    let isIncoming: Bool
}
