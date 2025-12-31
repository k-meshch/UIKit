//
//  ChatHeaderView.swift.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 26.12.2025.
//
import UIKit

final class ChatHeaderView: UIView {

    // MARK: - Style

    enum Style {
        static let backgroundColor: UIColor = .systemBackground

        static let backIconName: String = "chevron.left"
        static let backButtonTintColor: UIColor = .systemBlue

        static let titleFont: UIFont = .systemFont(ofSize: Metrics.titleFontSize, weight: .semibold)
        static let statusFont: UIFont = .systemFont(ofSize: Metrics.statusFontSize)

        static let statusTextColor: UIColor = .systemGray
        static let defaultStatusText: String = "last seen recently"

        static let avatarBackgroundColor: UIColor = .systemGray5
        static let separatorColor: UIColor = .systemGray5
    }

    // MARK: - Metrics

    enum Metrics {
        static let headerHeight: CGFloat = 56

        static let horizontalInset: CGFloat = 12

        static let avatarSize: CGFloat = 36
        static let avatarCornerRadius: CGFloat = 18

        static let titleFontSize: CGFloat = 17
        static let statusFontSize: CGFloat = 13

        static let titleStackSpacing: CGFloat = 2

        static let separatorHeight: CGFloat = 0.5
    }

    // MARK: - UI

    let backButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    private let statusLabel = UILabel()
    private let avatarImageView = UIImageView()
    private let bottomSeparator = UIView()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public

    func configure(
        title: String,
        avatarImage: UIImage?
    ) {
        titleLabel.text = title
        avatarImageView.image = avatarImage
    }

    // MARK: - UI Setup

    private func setupUI() {
        backgroundColor = Style.backgroundColor

        setupBackButton()
        setupLabels()
        setupAvatar()
        setupSeparator()
        setupLayout()
    }

    private func setupBackButton() {
        backButton.setImage(UIImage(systemName: Style.backIconName), for: .normal)
        backButton.tintColor = Style.backButtonTintColor
    }

    private func setupLabels() {
        titleLabel.font = Style.titleFont
        titleLabel.textAlignment = .center

        statusLabel.font = Style.statusFont
        statusLabel.textColor = Style.statusTextColor
        statusLabel.text = Style.defaultStatusText
    }

    private func setupAvatar() {
        avatarImageView.contentMode = .scaleAspectFill
        avatarImageView.layer.cornerRadius = Metrics.avatarCornerRadius
        avatarImageView.clipsToBounds = true
        avatarImageView.backgroundColor = Style.avatarBackgroundColor
    }

    private func setupSeparator() {
        bottomSeparator.backgroundColor = Style.separatorColor
    }

    private func setupLayout() {
        let titleStack = UIStackView(arrangedSubviews: [titleLabel, statusLabel])
        titleStack.axis = .vertical
        titleStack.alignment = .center
        titleStack.spacing = Metrics.titleStackSpacing

        [backButton, titleStack, avatarImageView, bottomSeparator].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: Metrics.headerHeight),

            backButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metrics.horizontalInset),
            backButton.centerYAnchor.constraint(equalTo: centerYAnchor),

            avatarImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metrics.horizontalInset),
            avatarImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            avatarImageView.widthAnchor.constraint(equalToConstant: Metrics.avatarSize),
            avatarImageView.heightAnchor.constraint(equalToConstant: Metrics.avatarSize),

            titleStack.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleStack.centerYAnchor.constraint(equalTo: centerYAnchor),

            bottomSeparator.leadingAnchor.constraint(equalTo: leadingAnchor),
            bottomSeparator.trailingAnchor.constraint(equalTo: trailingAnchor),
            bottomSeparator.bottomAnchor.constraint(equalTo: bottomAnchor),
            bottomSeparator.heightAnchor.constraint(equalToConstant: Metrics.separatorHeight)
        ])
    }
}
