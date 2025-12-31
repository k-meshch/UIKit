//
//  Chat.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

// an info for a unit of chat
import Foundation

struct Chat {
    let id: String
    let kind: ChatKind

    let title: String
    let lastMessageText: String
    let lastMessageDate: Date

    let unreadCount: Int
    var isPinned: Bool
    let isNewMessage: Bool
    let onlineStatus: Bool

    let avatarImageName: String
}
