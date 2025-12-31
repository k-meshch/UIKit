//
//  MessagePreview.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

enum ChatPreviewAction: String {
    case markAsUnread = "mark as unread"
    case pin = "pin"
    case mute = "mute"
    case delete = "delete"
}

final class ChatPreviewActionsView: UIView {

    // MARK: - Style

    enum Style {
        static let backgroundColor: UIColor = .systemBackground
        static let separatorColor: UIColor = UIColor(white: 0.9, alpha: 1)

        static let regularTitleColor: UIColor = .label
        static let destructiveTitleColor: UIColor = .systemRed

        static let buttonFont: UIFont = .systemFont(ofSize: Metrics.fontSize, weight: .regular)
    }

    // MARK: - Metrics

    enum Metrics {
        static let cornerRadius: CGFloat = 14

        static let fontSize: CGFloat = 17

        static let contentInsetTop: CGFloat = 14
        static let contentInsetLeft: CGFloat = 16
        static let contentInsetBottom: CGFloat = 14
        static let contentInsetRight: CGFloat = 16

        static let separatorHeight: CGFloat = 1 / UIScreen.main.scale
    }

    // MARK: - Properties

    var onAction: ((ChatPreviewAction) -> Void)?

    private let stack = UIStackView()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    // MARK: - Setup

    private func setup() {
        backgroundColor = Style.backgroundColor
        layer.cornerRadius = Metrics.cornerRadius
        clipsToBounds = true

        stack.axis = .vertical
        stack.spacing = 0
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        addRow(title: "Mark as Unread", action: .markAsUnread, isDestructive: false)
        addSeparator()
        addRow(title: "Pin", action: .pin, isDestructive: false)
        addSeparator()
        addRow(title: "Mute", action: .mute, isDestructive: false)
        addSeparator()
        addRow(title: "Delete", action: .delete, isDestructive: true)
    }

    private func addRow(title: String, action: ChatPreviewAction, isDestructive: Bool) {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.contentHorizontalAlignment = .left
        button.titleLabel?.font = Style.buttonFont
        button.contentEdgeInsets = UIEdgeInsets(
            top: Metrics.contentInsetTop,
            left: Metrics.contentInsetLeft,
            bottom: Metrics.contentInsetBottom,
            right: Metrics.contentInsetRight
        )
        button.tag = tag(for: action)

        if isDestructive {
            button.setTitleColor(Style.destructiveTitleColor, for: .normal)
        } else {
            button.setTitleColor(Style.regularTitleColor, for: .normal)
        }

        button.addTarget(self, action: #selector(rowTapped(_:)), for: .touchUpInside)
        stack.addArrangedSubview(button)
    }

    private func addSeparator() {
        let sep = UIView()
        sep.backgroundColor = Style.separatorColor
        sep.translatesAutoresizingMaskIntoConstraints = false
        sep.heightAnchor.constraint(equalToConstant: Metrics.separatorHeight).isActive = true
        stack.addArrangedSubview(sep)
    }

    private func tag(for action: ChatPreviewAction) -> Int {
        switch action {
        case .markAsUnread: return 1
        case .pin: return 2
        case .mute: return 3
        case .delete: return 4
        }
    }

    private func action(for tag: Int) -> ChatPreviewAction? {
        switch tag {
        case 1: return .markAsUnread
        case 2: return .pin
        case 3: return .mute
        case 4: return .delete
        default: return nil
        }
    }

    @objc private func rowTapped(_ sender: UIButton) {
        guard let action = action(for: sender.tag) else { return }
        onAction?(action)
    }
}
