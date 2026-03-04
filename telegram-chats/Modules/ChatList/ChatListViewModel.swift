//
//  ChatListViewModel.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//


import Foundation

final class ChatListViewModel {
    // MARK: - Output
    var onDataUpdated: (([Chat]) -> Void)?

    // MARK: - Storage
    private var allChats: [Chat] = []
    private(set) var chats: [Chat] = [] {
        didSet {
            onDataUpdated?(chats)
        }
    }

    init() {
        loadChats()
    }

    func chat(at index: Int) -> Chat {
        chats[index]
    }

    var numberOfChats: Int {
        chats.count
    }

    func updateChats(_ newChats: [Chat]) {
        allChats = newChats
        rebuildList()
    }

    func dateString(for chat: Chat) -> String {
        let calendar = Calendar.current
        let date = chat.lastMessageDate
        let now = Date()
        let formatter = DateFormatter()

        if calendar.isDateInToday(date) {
            formatter.dateFormat = "HH:mm"
            return formatter.string(from: date)
        }

        if let days = calendar.dateComponents([.day], from: date, to: now).day,
           days >= 1 && days <= 6 {
            formatter.dateFormat = "E"
            return formatter.string(from: date).lowercased()
        }

        formatter.dateFormat = "dd.MM"
        return formatter.string(from: date)
    }

    private func loadChats() {
        allChats = ChatService.shared.fetchChats()
        rebuildList()
    }
    
    private func timeBucketRank(for date: Date) -> Int {
        let calendar = Calendar.current
        let now = Date()

        if calendar.isDateInToday(date) {
            return 0 // today (HH:mm)
        }

        if let days = calendar.dateComponents([.day], from: date, to: now).day,
           days >= 1 && days <= 6 {
            return 1 // weekday
        }

        return 2 // old date (dd.MM)
    }

    private func rebuildList() {

        // pinned(max 3)
        let pinned = allChats
            .filter { $0.isPinned }
            .sorted { $0.lastMessageDate > $1.lastMessageDate }
            .prefix(3)

        let pinnedIds = Set(pinned.map { $0.id })

        let rest = allChats.filter { !pinnedIds.contains($0.id) }

        let sortedRest = rest.sorted { a, b in

            // 1) unread higher than read
            let aUnread = a.unreadCount > 0
            let bUnread = b.unreadCount > 0
            if aUnread != bUnread { return aUnread && !bUnread }

            // 2) bucket: today -> weekday -> old date
            let aBucket = timeBucketRank(for: a.lastMessageDate)
            let bBucket = timeBucketRank(for: b.lastMessageDate)
            if aBucket != bBucket { return aBucket < bBucket }

            // 3) inside the bucket - by date
            if a.lastMessageDate != b.lastMessageDate {
                return a.lastMessageDate > b.lastMessageDate
            }

            // 4) stability
            return a.title < b.title
        }

        chats = Array(pinned) + sortedRest
    }

}
