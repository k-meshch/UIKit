//
//  MockDataService.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 10.12.2025.
//

// mock data for a list of chat cells
import Foundation

final class MockDataService {

    static let messages = [
        "leasing-agreement.pdf", "Sending you the file now 📁", "Let's catch up tomorrow at 10 AM", "Check out this video, it's hilarious 😂", "Do you have a minute to chat?", "Are we still meeting today?", "Don't forget about tomorrow's presentation", "The meeting starts in 15 minutes", "Can you review this document?", "Thanks for your help with this!", "Happy birthday! 🎉", "What's your plan for the weekend?", "I'll be there in 10 minutes", "Could you send me that link again?", "Great job on the project!", "Let me know if you need anything", "Coffee later this afternoon?", "Running a bit late, sorry!", "Did you see the latest news?", "Your feedback would be appreciated", "Looking forward to our call", "Can we reschedule to Friday?", "OMG did you see new tiktok trend?", "Are you coming to the party?", "I need some hw help", "Remember to submit by EOD", "Can I call you?", "I think we need to talk", "Travel safe! ✈️", "I like your new inst post!", "Need your approval on this...", "Weather looks great today ☀️", "Can you pick up some coffee?", "Team dinner next Thursday?", "Flight has been delayed", "Congratulations on the promotion!", "Call me when you're free", "Your order is ready for pickup", "Let's work on this together", "Enjoy your vacation! 🏖️", "Meeting room changed to 302", "Do you have the latest version?", "Let's grab lunch tomorrow", "Check your email for details", "New features have been released", "Can you proofread this for me?", "System maintenance tonight", "Thanks for the quick response!", "Let's aim for next week", "Looking forward to hearing from you"
    ]

    private static let names = [
        "Saved Messages", "Maria Garcia", "Alex Smith", "Emma Wilson", "David Brown", "Sarah Lee", "Michael Chen", "Jennifer Taylor", "Robert Davis", "Lisa Anderson", "Daniel Martinez", "Emily Thomas", "Christopher White", "Jessica Moore", "Matthew Jackson", "Amanda Thompson", "James Harris", "Ashley Martin", "William Clark", "Samantha Rodriguez", "Joseph Lewis", "Megan Walker", "Joshua Hall", "Olivia Young", "Andrew Allen", "Sophia King", "Ryan Wright", "Chloe Scott", "Kevin Green", "Natalie Adams", "Brian Nelson", "Grace Baker", "Jason Hill", "Isabella Carter", "Eric Mitchell", "Hannah Perez", "Steven Roberts", "Victoria Turner", "Justin Phillips", "Bob Campbell", "Brandon Parker", "Rachel Evans", "Benjamin Edwards", "Kayla Collins", "Samuel Stewart", "Alyssa Sanchez", "Patrick Morris", "Mia Rogers", "Nicholas Reed", "Alexis Cook"
    ]

    private static let avatarImageNames = ["saved", "maria", "alex", "emma", "david", "sarah", "michael", "jennifer", "robert", "lisa", "daniel", "emily", "christopher", "jessica", "matthew", "amanda", "james", "ashley", "william", "samantha", "joseph", "megan", "joshua", "olivia", "andrew", "sophia", "ryan", "chloe", "kevin", "natalie", "brian", "grace", "jason", "isabella", "eric", "hannah", "steven", "victoria", "justin", "bob", "brandon", "rachel", "benjamin", "kayla", "samuel", "alyssa", "patrick", "mia", "nicholas", "alexis"]


    static func makeChats(count: Int) -> [Chat] {
        let maxCount = min(count, names.count)
        var chats: [Chat] = []

        let now = Date()

        for index in 0..<maxCount {

            let isPinned = index <= 2
            let isUnread = index >= 3 && index <= 5

            //the older index -> the older the data is
            let lastMessageDate = now.addingTimeInterval(-TimeInterval(index * 3600))

            let chat = Chat(
                id: UUID().uuidString,
                kind: index == 0 ? .savedMessages : .privateChat,
                title: names[index],
                lastMessageText: messages[index],
                lastMessageDate: lastMessageDate,
                unreadCount: isUnread ? 3 : 0,
                isPinned: isPinned,
                isNewMessage: isUnread,
                onlineStatus: false,
                avatarImageName: avatarImageNames[index]
            )

            chats.append(chat)
        }

        return chats
    }


}
