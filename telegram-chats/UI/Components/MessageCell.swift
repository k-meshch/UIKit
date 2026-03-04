//
//  MessageCell.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

final class MessageCell: UITableViewCell {

    enum Style {
        static let backgroundColor: UIColor = .clear

        static let bubbleCornerRadius: CGFloat = 16

        static let messageFont: UIFont = .systemFont(ofSize: Metrics.messageFontSize)
        static let messageTextColor: UIColor = UIColor(white: Metrics.messageTextWhite, alpha: Metrics.messageTextAlpha)

        static let timeFont: UIFont = .systemFont(ofSize: Metrics.timeFontSize)
        static let timeTextColor: UIColor = UIColor(white: Metrics.timeTextWhite, alpha: Metrics.timeTextAlpha)

        static let incomingBubbleColor: UIColor = .white
        static let outgoingBubbleColor = UIColor(
            red: 210 / 255,
            green: 244 / 255,
            blue: 200 / 255,
            alpha: 1
        )

        static let timeFormat: String = "HH:mm"
    }

    enum Metrics {
        static let messageFontSize: CGFloat = 15
        static let timeFontSize: CGFloat = 11

        static let messageTextWhite: CGFloat = 0.15
        static let messageTextAlpha: CGFloat = 1

        static let timeTextWhite: CGFloat = 0.55
        static let timeTextAlpha: CGFloat = 1

        static let rowStackSpacing: CGFloat = 6

        static let bubbleHorizontalInset: CGFloat = 12
        static let bubbleTopInset: CGFloat = 4
        static let bubbleBottomInset: CGFloat = 4

        static let bubbleWidthMultiplier: CGFloat = 0.75

        static let contentTopInset: CGFloat = 8
        static let contentLeadingInset: CGFloat = 12
        static let contentTrailingInset: CGFloat = 10
        static let contentBottomInset: CGFloat = 8
    }

    private let bubbleView = UIView()

    private let messageLabel = UILabel()
    private let timeLabel = UILabel()
    private let rowStack = UIStackView()

    private var leadingConstraint: NSLayoutConstraint!
    private var trailingConstraint: NSLayoutConstraint!

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        selectionStyle = .none
        backgroundColor = Style.backgroundColor
        contentView.backgroundColor = Style.backgroundColor

        bubbleView.layer.cornerRadius = Style.bubbleCornerRadius
        bubbleView.clipsToBounds = true

        messageLabel.font = Style.messageFont
        messageLabel.textColor = Style.messageTextColor
        messageLabel.numberOfLines = 0
        messageLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

        timeLabel.font = Style.timeFont
        timeLabel.textColor = Style.timeTextColor
        timeLabel.setContentHuggingPriority(.required, for: .horizontal)
        timeLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        rowStack.axis = .horizontal
        rowStack.alignment = .lastBaseline
        rowStack.spacing = Metrics.rowStackSpacing
        rowStack.addArrangedSubview(messageLabel)
        rowStack.addArrangedSubview(timeLabel)

        contentView.addSubview(bubbleView)
        bubbleView.translatesAutoresizingMaskIntoConstraints = false

        bubbleView.addSubview(rowStack)
        rowStack.translatesAutoresizingMaskIntoConstraints = false

        leadingConstraint = bubbleView.leadingAnchor.constraint(
            equalTo: contentView.leadingAnchor,
            constant: Metrics.bubbleHorizontalInset
        )
        trailingConstraint = bubbleView.trailingAnchor.constraint(
            equalTo: contentView.trailingAnchor,
            constant: -Metrics.bubbleHorizontalInset
        )

        NSLayoutConstraint.activate([
            bubbleView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Metrics.bubbleTopInset),
            bubbleView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Metrics.bubbleBottomInset),
            bubbleView.widthAnchor.constraint(lessThanOrEqualTo: contentView.widthAnchor, multiplier: Metrics.bubbleWidthMultiplier),

            rowStack.topAnchor.constraint(equalTo: bubbleView.topAnchor, constant: Metrics.contentTopInset),
            rowStack.leadingAnchor.constraint(equalTo: bubbleView.leadingAnchor, constant: Metrics.contentLeadingInset),
            rowStack.trailingAnchor.constraint(equalTo: bubbleView.trailingAnchor, constant: -Metrics.contentTrailingInset),
            rowStack.bottomAnchor.constraint(equalTo: bubbleView.bottomAnchor, constant: -Metrics.contentBottomInset),

            leadingConstraint,
            trailingConstraint
        ])
    }

    func configure(with message: Message) {
        messageLabel.text = message.text
        timeLabel.text = timeString(from: message.date)

        if message.isIncoming {
            bubbleView.backgroundColor = Style.incomingBubbleColor
            leadingConstraint.isActive = true
            trailingConstraint.isActive = false
        } else {
            bubbleView.backgroundColor = Style.outgoingBubbleColor
            leadingConstraint.isActive = false
            trailingConstraint.isActive = true
        }
    }

    private func timeString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = Style.timeFormat
        return formatter.string(from: date)
    }
}
