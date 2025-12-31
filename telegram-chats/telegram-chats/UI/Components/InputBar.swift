//
//  InputBar.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

// "write a message" line when you fully open a chat
import UIKit

final class InputBar: UIView {

    enum Style {
        static let backgroundColor: UIColor = .systemBackground
        static let topSeparatorColor: UIColor = .systemGray5

        static let attachIconName: String = "paperclip"
        static let micIconName: String = "mic.fill"
        static let sendIconName: String = "paperplane.fill"

        static let attachTintColor: UIColor = .systemGray
        static let micTintColor: UIColor = .systemGray
        static let sendTintColor: UIColor = .systemBlue

        static let bubbleBackgroundColor: UIColor = .systemGray6

        static let textFieldPlaceholder: String = "Message"
        static let textFieldBackgroundColor: UIColor = .clear
        static let textFieldFont: UIFont = .systemFont(ofSize: Metrics.textFieldFontSize)
    }

    enum Metrics {
        static let height: CGFloat = 56

        static let topSeparatorHeight: CGFloat = 0.5

        static let sideInset: CGFloat = 10
        static let buttonSize: CGFloat = 34

        static let bubbleLeadingSpacing: CGFloat = 8
        static let bubbleTrailingSpacing: CGFloat = 8
        static let bubbleHeight: CGFloat = 36
        static let bubbleCornerRadius: CGFloat = 18

        static let textFieldFontSize: CGFloat = 16
        static let textFieldPadding: CGFloat = 12
    }

    var onAttachTapped: (() -> Void)?
    var onMicTapped: (() -> Void)?
    var onSendTapped: ((String) -> Void)?

    private let topSeparator = UIView()

    private let attachButton = UIButton(type: .system)
    private let micButton = UIButton(type: .system)
    private let sendButton = UIButton(type: .system)

    private let bubbleView = UIView()
    private let textField = UITextField()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        updateRightButton()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
        updateRightButton()
    }

    func clear() {
        textField.text = nil
        updateRightButton()
    }

    private func setupUI() {
        backgroundColor = Style.backgroundColor

        topSeparator.backgroundColor = Style.topSeparatorColor

        // Attach
        attachButton.setImage(UIImage(systemName: Style.attachIconName), for: .normal)
        attachButton.tintColor = Style.attachTintColor
        attachButton.addTarget(self, action: #selector(attachTapped), for: .touchUpInside)

        // Bubble
        bubbleView.backgroundColor = Style.bubbleBackgroundColor
        bubbleView.layer.cornerRadius = Metrics.bubbleCornerRadius
        bubbleView.layer.masksToBounds = true

        // TextField
        textField.placeholder = Style.textFieldPlaceholder
        textField.backgroundColor = Style.textFieldBackgroundColor
        textField.borderStyle = .none
        textField.font = Style.textFieldFont
        textField.returnKeyType = .send
        textField.delegate = self
        textField.setLeftPadding(Metrics.textFieldPadding)
        textField.setRightPadding(Metrics.textFieldPadding)
        textField.addTarget(self, action: #selector(textChanged), for: .editingChanged)

        // Mic
        micButton.setImage(UIImage(systemName: Style.micIconName), for: .normal)
        micButton.tintColor = Style.micTintColor
        micButton.addTarget(self, action: #selector(micTapped), for: .touchUpInside)

        // Send (hidden until has text)
        sendButton.setImage(UIImage(systemName: Style.sendIconName), for: .normal)
        sendButton.tintColor = Style.sendTintColor
        sendButton.addTarget(self, action: #selector(sendTapped), for: .touchUpInside)

        [topSeparator, attachButton, bubbleView, micButton, sendButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }

        bubbleView.addSubview(textField)
        textField.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: Metrics.height),

            topSeparator.topAnchor.constraint(equalTo: topAnchor),
            topSeparator.leadingAnchor.constraint(equalTo: leadingAnchor),
            topSeparator.trailingAnchor.constraint(equalTo: trailingAnchor),
            topSeparator.heightAnchor.constraint(equalToConstant: Metrics.topSeparatorHeight),

            attachButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metrics.sideInset),
            attachButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            attachButton.widthAnchor.constraint(equalToConstant: Metrics.buttonSize),
            attachButton.heightAnchor.constraint(equalToConstant: Metrics.buttonSize),

            micButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metrics.sideInset),
            micButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            micButton.widthAnchor.constraint(equalToConstant: Metrics.buttonSize),
            micButton.heightAnchor.constraint(equalToConstant: Metrics.buttonSize),

            sendButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metrics.sideInset),
            sendButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            sendButton.widthAnchor.constraint(equalToConstant: Metrics.buttonSize),
            sendButton.heightAnchor.constraint(equalToConstant: Metrics.buttonSize),

            bubbleView.leadingAnchor.constraint(equalTo: attachButton.trailingAnchor, constant: Metrics.bubbleLeadingSpacing),
            bubbleView.trailingAnchor.constraint(equalTo: micButton.leadingAnchor, constant: -Metrics.bubbleTrailingSpacing),
            bubbleView.centerYAnchor.constraint(equalTo: centerYAnchor),
            bubbleView.heightAnchor.constraint(equalToConstant: Metrics.bubbleHeight),

            textField.leadingAnchor.constraint(equalTo: bubbleView.leadingAnchor),
            textField.trailingAnchor.constraint(equalTo: bubbleView.trailingAnchor),
            textField.topAnchor.constraint(equalTo: bubbleView.topAnchor),
            textField.bottomAnchor.constraint(equalTo: bubbleView.bottomAnchor)
        ])
    }

    private func updateRightButton() {
        let hasText = !(textField.text ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty
        micButton.isHidden = hasText
        sendButton.isHidden = !hasText
    }

    // MARK: - Actions

    @objc private func textChanged() {
        updateRightButton()
    }

    @objc private func attachTapped() {
        print("attach is tapped")
        onAttachTapped?()
    }

    @objc private func micTapped() {
        print("mic is tapped")
        onMicTapped?()
    }

    @objc private func sendTapped() {
        let text = textField.text ?? ""
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        print("your message was sent")
        onSendTapped?(trimmed)

        clear()
    }
}

// MARK: - UITextFieldDelegate

extension InputBar: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        sendTapped()
        return false
    }
}

// MARK: - Padding helpers

extension UITextField {
    func setLeftPadding(_ value: CGFloat) {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: value, height: 1))
        leftView = view
        leftViewMode = .always
    }

    func setRightPadding(_ value: CGFloat) {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: value, height: 1))
        rightView = view
        rightViewMode = .always
    }
}
