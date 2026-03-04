//
//  ChatService.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

import Foundation

final class ChatService {

    static let shared = ChatService()

    private var chats: [Chat] = []
    private var messagesByChatId: [String: [Message]] = [:]

    private init() {
        seedIfNeeded()
    }

    func fetchChats() -> [Chat] {
        seedIfNeeded()
        return chats
    }

    func chat(with chatId: String) -> Chat? {
        seedIfNeeded()
        return chats.first { $0.id == chatId }
    }

    func messages(for chatId: String) -> [Message] {
        seedIfNeeded()
        return messagesByChatId[chatId] ?? []
    }

    // MARK: - Seed

    private func seedIfNeeded() {
        guard chats.isEmpty else { return }

        chats = MockDataService.makeChats(count: 50)

        for (index, chat) in chats.enumerated() {
            if chat.kind == .savedMessages {
                // checks that last message is the same from the list
                messagesByChatId[chat.id] = makeSavedNotes(
                    chatId: chat.id,
                    lastTextMustMatch: chat.lastMessageText
                )
            } else {
                messagesByChatId[chat.id] = makeDialog(
                    chatId: chat.id,
                    chatIndex: index,
                    lastTextMustMatch: chat.lastMessageText
                )
            }
        }
    }

    // 6 notes + last one displayed from the list
    private func makeSavedNotes(chatId: String, lastTextMustMatch: String) -> [Message] {
        let notesPrefix = [
            "call Jeff tmrw",
            "order white socks",
            "pay electricity bill",
            "idea: redesign chat list",
            "buy flight tickets",
            "check passport expiration"
        ]

        var texts = notesPrefix
        texts.append(lastTextMustMatch)

        let lastDate = Date()
        let startDate = lastDate.addingTimeInterval(-TimeInterval(texts.count * 300))

        return texts.enumerated().map { i, text in
            Message(
                id: UUID().uuidString,
                chatId: chatId,
                text: text,
                date: startDate.addingTimeInterval(TimeInterval(i * 300)), // saved messages interval in seconds
                isIncoming: false
            )
        }
    }

    private func makeDialog(chatId: String, chatIndex: Int, lastTextMustMatch: String) -> [Message] {
        let prefix = dialogPrefixes[chatIndex % dialogPrefixes.count]
        var result: [Message] = []

        for (i, text) in prefix.enumerated() {
            result.append(
                Message(
                    id: UUID().uuidString,
                    chatId: chatId,
                    text: text,
                    date: Date().addingTimeInterval(TimeInterval(-((prefix.count - i) * 120))), // 120 - dialog messages interval in seconds
                    isIncoming: i % 2 == 0
                )
            )
        }

        result.append(
            Message(
                id: UUID().uuidString,
                chatId: chatId,
                text: lastTextMustMatch,
                date: Date(),
                isIncoming: true
            )
        )

        return result
    }

    private let dialogPrefixes: [[String]] = [
        ["Hey!", "Hi 🙂", "Did you manage to check the file?", "Yes, just finished", "Any issues?", "Looks fine overall", "One more thing though…"],
        ["Quick question", "Sure, what's up?", "About our meeting", "Yes?", "I might be late", "No worries", "Just letting you know"],
        ["Morning!", "Good morning", "Did you see my last email?", "Not yet", "Please check when you can", "Sure thing", "Thanks!"],
        ["Hey, are you free?", "In a few minutes", "Need your opinion", "Sure", "About the document", "Which part?", "The final section"]
    ]
}
