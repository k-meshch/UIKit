//
//  ChatCell.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

// a unit of a single chat (!no scrollview here)

import UIKit

final class ChatCell: UIView {

    // MARK: - Style

    enum Style {
        static let backgroundColor: UIColor = .white

        static let separatorColor: UIColor = UIColor.lightGray.withAlphaComponent(Metrics.separatorAlpha)

        static let onlineIndicatorColor = UIColor(
            red: 0 / 255,
            green: 100 / 255,
            blue: 0 / 255,
            alpha: 1
        )

        static let lastMessageTextColor: UIColor = .gray
        static let dateTextColor: UIColor = .lightGray

        static let unreadBadgeTextColor: UIColor = .white
        static let unreadBadgeBackgroundColor: UIColor = .systemBlue

        static let pinnedImageName: String = "pin.fill"
        static let pinnedTintColor: UIColor = .gray

        static let titleFontSemibold: UIFont = .systemFont(ofSize: Metrics.titleFontSize, weight: .semibold)
        static let titleFontBold: UIFont = .systemFont(ofSize: Metrics.titleFontSize, weight: .bold)
        static let titleFontRegular: UIFont = .systemFont(ofSize: Metrics.titleFontSize, weight: .regular)

        static let lastMessageFont: UIFont = .systemFont(ofSize: Metrics.lastMessageFontSize)
        static let dateFont: UIFont = .systemFont(ofSize: Metrics.dateFontSize)
        static let unreadBadgeFont: UIFont = .systemFont(ofSize: Metrics.unreadBadgeFontSize, weight: .bold)
    }

    // MARK: - Metrics

    enum Metrics {
        static let avatarCornerRadius: CGFloat = 28
        static let avatarSize: CGFloat = 56
        static let avatarLeadingInset: CGFloat = 16

        static let onlineIndicatorCornerRadius: CGFloat = 6
        static let onlineIndicatorSize: CGFloat = 12

        static let titleTopInset: CGFloat = 12
        static let titleLeadingToAvatar: CGFloat = 12

        static let lastMessageTopSpacing: CGFloat = 4
        static let lastMessageTrailingInset: CGFloat = 80

        static let dateTrailingInset: CGFloat = 16

        static let unreadBadgeTopSpacing: CGFloat = 8
        static let unreadBadgeMinWidth: CGFloat = 20
        static let unreadBadgeHeight: CGFloat = 20
        static let unreadBadgeCornerRadius: CGFloat = 10

        static let pinnedSize: CGFloat = 14
        static let pinnedToDateSpacing: CGFloat = 8

        static let separatorLeadingInset: CGFloat = 84
        static let separatorHeight: CGFloat = 1
        static let separatorAlpha: CGFloat = 0.3

        static let titleFontSize: CGFloat = 16
        static let lastMessageFontSize: CGFloat = 14
        static let dateFontSize: CGFloat = 12
        static let unreadBadgeFontSize: CGFloat = 12
    }

    // MARK: - UI

    private let avatarImageView = UIImageView()
    private let onlineIndicatorView = UIView()

    private let titleLabel = UILabel()
    private let lastMessageLabel = UILabel()
    private let dateLabel = UILabel()

    private let unreadBadgeLabel = UILabel()
    private let pinnedImageView = UIImageView()

    // Separator
    private let separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = Style.separatorColor
        view.isHidden = true
        return view
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    // MARK: - Public

    func configure(with chat: Chat, dateString: String) {
        titleLabel.text = chat.title
        lastMessageLabel.text = chat.lastMessageText
        dateLabel.text = dateString

        avatarImageView.image = nil // важно для reuse

        ImageLoader.shared.loadImage(named: chat.avatarImageName) { [weak self] image in
            self?.avatarImageView.image = image
        }

        configureUnread(chat.unreadCount)
        configurePinned(chat.isPinned)
        configureOnline(chat.onlineStatus)
        configureNewMessage(chat.isNewMessage)
    }

    /// Включает разделительную линию
    func showSeparator(_ show: Bool) {
        separatorView.isHidden = !show
    }

    // MARK: - Setup

    private func setup() {
        setupViews()
        setupConstraints()
        setupAppearance()
    }

    private func setupViews() {
        addSubview(avatarImageView)
        addSubview(onlineIndicatorView)
        addSubview(titleLabel)
        addSubview(lastMessageLabel)
        addSubview(dateLabel)
        addSubview(unreadBadgeLabel)
        addSubview(pinnedImageView)
        addSubview(separatorView)
    }

    private func setupAppearance() {
        backgroundColor = Style.backgroundColor

        avatarImageView.layer.cornerRadius = Metrics.avatarCornerRadius
        avatarImageView.clipsToBounds = true

        onlineIndicatorView.layer.cornerRadius = Metrics.onlineIndicatorCornerRadius
        onlineIndicatorView.backgroundColor = Style.onlineIndicatorColor
        onlineIndicatorView.isHidden = true

        titleLabel.font = Style.titleFontSemibold

        lastMessageLabel.font = Style.lastMessageFont
        lastMessageLabel.textColor = Style.lastMessageTextColor

        dateLabel.font = Style.dateFont
        dateLabel.textColor = Style.dateTextColor

        unreadBadgeLabel.font = Style.unreadBadgeFont
        unreadBadgeLabel.textColor = Style.unreadBadgeTextColor
        unreadBadgeLabel.backgroundColor = Style.unreadBadgeBackgroundColor
        unreadBadgeLabel.textAlignment = .center
        unreadBadgeLabel.layer.cornerRadius = Metrics.unreadBadgeCornerRadius
        unreadBadgeLabel.clipsToBounds = true
        unreadBadgeLabel.isHidden = true

        pinnedImageView.image = UIImage(systemName: Style.pinnedImageName)
        pinnedImageView.tintColor = Style.pinnedTintColor
        pinnedImageView.isHidden = true

        NSLayoutConstraint.activate([
            pinnedImageView.widthAnchor.constraint(equalToConstant: Metrics.pinnedSize),
            pinnedImageView.heightAnchor.constraint(equalToConstant: Metrics.pinnedSize)
        ])
    }

    private func setupConstraints() {
        [
            avatarImageView,
            onlineIndicatorView,
            titleLabel,
            lastMessageLabel,
            dateLabel,
            unreadBadgeLabel,
            pinnedImageView,
            separatorView
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            avatarImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metrics.avatarLeadingInset),
            avatarImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            avatarImageView.widthAnchor.constraint(equalToConstant: Metrics.avatarSize),
            avatarImageView.heightAnchor.constraint(equalToConstant: Metrics.avatarSize),

            onlineIndicatorView.trailingAnchor.constraint(equalTo: avatarImageView.trailingAnchor),
            onlineIndicatorView.bottomAnchor.constraint(equalTo: avatarImageView.bottomAnchor),
            onlineIndicatorView.widthAnchor.constraint(equalToConstant: Metrics.onlineIndicatorSize),
            onlineIndicatorView.heightAnchor.constraint(equalToConstant: Metrics.onlineIndicatorSize),

            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: Metrics.titleTopInset),
            titleLabel.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: Metrics.titleLeadingToAvatar),

            lastMessageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Metrics.lastMessageTopSpacing),
            lastMessageLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            lastMessageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metrics.lastMessageTrailingInset),

            dateLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metrics.dateTrailingInset),
            dateLabel.topAnchor.constraint(equalTo: titleLabel.topAnchor),

            unreadBadgeLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metrics.dateTrailingInset),
            unreadBadgeLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: Metrics.unreadBadgeTopSpacing),
            unreadBadgeLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: Metrics.unreadBadgeMinWidth),
            unreadBadgeLabel.heightAnchor.constraint(equalToConstant: Metrics.unreadBadgeHeight),

            pinnedImageView.trailingAnchor.constraint(equalTo: dateLabel.leadingAnchor, constant: -Metrics.pinnedToDateSpacing),
            pinnedImageView.centerYAnchor.constraint(equalTo: dateLabel.centerYAnchor),

            // Separator внизу
            separatorView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metrics.separatorLeadingInset),
            separatorView.trailingAnchor.constraint(equalTo: trailingAnchor),
            separatorView.bottomAnchor.constraint(equalTo: bottomAnchor),
            separatorView.heightAnchor.constraint(equalToConstant: Metrics.separatorHeight)
        ])
    }

    func resetForReuse() {
        avatarImageView.image = nil
        titleLabel.text = nil
        lastMessageLabel.text = nil
        dateLabel.text = nil
        unreadBadgeLabel.isHidden = true
        pinnedImageView.isHidden = true
        onlineIndicatorView.isHidden = true
    }

    // MARK: - UI Logic

    private func configureUnread(_ count: Int) {
        unreadBadgeLabel.isHidden = count == 0
        unreadBadgeLabel.text = "\(count)"
    }

    private func configurePinned(_ isPinned: Bool) {
        pinnedImageView.isHidden = !isPinned
    }

    private func configureOnline(_ isOnline: Bool) {
        onlineIndicatorView.isHidden = !isOnline
    }

    private func configureNewMessage(_ isNew: Bool) {
        titleLabel.font = isNew
            ? Style.titleFontBold
            : Style.titleFontRegular
    }
}
