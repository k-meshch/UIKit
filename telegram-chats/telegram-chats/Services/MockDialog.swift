//
//  MockDialogData.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 26.12.2025.
//
import Foundation

enum MockDialog {

    // MARK: - Style

    enum Style { }

    // MARK: - Metrics

    enum Metrics {
        static let privateDialogMessageIntervalSeconds: TimeInterval = 60
        static let savedMessagesIntervalSeconds: TimeInterval = 120

        static let savedMessagesLastTextIndex: Int = 0
    }

    static func makeMessages(
        chatId: String,
        chatIndex: Int,
        isSavedMessages: Bool
    ) -> [Message] {

        if isSavedMessages {
            return makeSavedMessages(chatId: chatId)
        } else {
            return makePrivateDialog(chatId: chatId, chatIndex: chatIndex)
        }
    }

    // MARK: - Private Logic

    private static func makePrivateDialog(
        chatId: String,
        chatIndex: Int
    ) -> [Message] {

        let prefix = dialogPrefixes[chatIndex % dialogPrefixes.count]
        let lastText = MockDataService.messages[chatIndex]

        var result: [Message] = []

        let lastDate = Date()
        let startDate = lastDate.addingTimeInterval(-TimeInterval(prefix.count) * Metrics.privateDialogMessageIntervalSeconds)

        for (i, text) in prefix.enumerated() {
            result.append(
                Message(
                    id: UUID().uuidString,
                    chatId: chatId,
                    text: text,
                    date: startDate.addingTimeInterval(TimeInterval(i) * Metrics.privateDialogMessageIntervalSeconds),
                    isIncoming: i % 2 == 0
                )
            )
        }

        result.append(
            Message(
                id: UUID().uuidString,
                chatId: chatId,
                text: lastText,
                date: lastDate,
                isIncoming: true
            )
        )

        return result
    }

    private static func makeSavedMessages(
        chatId: String
    ) -> [Message] {

        let notesPrefix = [
            "Call Jeff tomorrow",
            "Order white socks",
            "Pay electricity bill",
            "Idea: redesign chat list",
            "Buy flight tickets",
            "Check passport expiration"
        ]

        // last message must be the same as from the list
        let lastTextMustMatch = MockDataService.messages[Metrics.savedMessagesLastTextIndex]

        var texts = notesPrefix
        texts.append(lastTextMustMatch)

        let lastDate = Date()
        let startDate = lastDate.addingTimeInterval(-TimeInterval(texts.count) * Metrics.savedMessagesIntervalSeconds)

        return texts.enumerated().map { i, text in
            Message(
                id: UUID().uuidString,
                chatId: chatId,
                text: text,
                date: startDate.addingTimeInterval(TimeInterval(i) * Metrics.savedMessagesIntervalSeconds),
                isIncoming: false
            )
        }
    }

    // MARK: - Dialog Prefixes

    private static let dialogPrefixes: [[String]] = [
        [
            "Hey!",
            "Hi 🙂",
            "Did you manage to check the file?",
            "Yes, just finished",
            "Any issues?",
            "Looks fine overall",
            "One more thing though…"
        ],
        [
            "Quick question",
            "Sure, what's up?",
            "About our meeting",
            "Yes?",
            "I might be late",
            "No worries",
            "Just letting you know"
        ],
        [
            "Morning!",
            "Good morning",
            "Did you see my last email?",
            "Not yet",
            "Please check when you can",
            "Sure thing",
            "Thanks!"
        ],
        [
            "Hey, are you free?",
            "In a few minutes",
            "Need your opinion",
            "Sure",
            "About the document",
            "Which part?",
            "The final section"
        ]
    ]
}
