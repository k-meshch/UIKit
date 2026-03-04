//
//  Untitled.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 19.12.2025.
//

import UIKit

final class ChatTableViewCell: UITableViewCell {

    private let chatView = ChatCell()

    override func prepareForReuse() {
       super.prepareForReuse()
       chatView.resetForReuse()
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        contentView.addSubview(chatView)
        chatView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            chatView.topAnchor.constraint(equalTo: contentView.topAnchor),
            chatView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            chatView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            chatView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }

    func configure(with chat: Chat, dateString: String) {
        chatView.configure(with: chat, dateString: dateString)
        chatView.showSeparator(true)
    }

}
