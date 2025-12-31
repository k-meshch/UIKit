//
//  TabBar.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 28.11.2025.
//
import UIKit

class TabBar: UIView {
    private let contactsButton = UIButton()
    private let callsButton = UIButton()
    private let chatsButton = UIButton()
    private let settingsButton = UIButton()
    private let separatorLine = UIView()
    
    private enum Metrics {
        static let separatorHeight: CGFloat = 1
        static let buttonWidth: CGFloat = 60
        static let edgePadding: CGFloat = 12
        static let centerOffset: CGFloat = -12
        static let centerButtonOffset: CGFloat = 24
        static let imageSize: CGFloat = 28
        static let cornerRadius: CGFloat = 14
        static let stackSpacing: CGFloat = 6
    }
        
    private enum Style {
        static let backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 0.98, alpha: 1.0)
        static let separatorColor = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
        static let buttonTintColor: UIColor = .gray
        static let labelFont = UIFont.systemFont(ofSize: 11)
        static let labelTextColor: UIColor = .gray
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        backgroundColor = Style.backgroundColor
        separatorLine.backgroundColor = Style.separatorColor
        
        addSubview(separatorLine)
        addSubview(contactsButton)
        addSubview(callsButton)
        addSubview(chatsButton)
        addSubview(settingsButton)
        
        setupButtons()
        setupConstraints()
    }
    
    private func setupButtons() {
        createVerticalButton(
            button: contactsButton,
            image: UIImage(systemName: "person.2.fill"),
            title: "Contacts"
        )
        
        createVerticalButton(
            button: callsButton,
            image: UIImage(systemName: "phone.fill"),
            title: "Calls"
        )
        
        createVerticalButton(
            button: chatsButton,
            image: UIImage(systemName: "bubble.left.and.bubble.right.fill"),
            title: "Chats"
        )
        
        createSettingsButton() // separate func for settings bc of circle pic
        
        contactsButton.addTarget(self, action: #selector(contactsTapped), for: .touchUpInside)
        callsButton.addTarget(self, action: #selector(callsTapped), for: .touchUpInside)
        chatsButton.addTarget(self, action: #selector(chatsTapped), for: .touchUpInside)
        settingsButton.addTarget(self, action: #selector(settingsTapped), for: .touchUpInside)
    }
    
    private func createVerticalButton(button: UIButton, image: UIImage?, title: String) {
        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = Style.buttonTintColor
        
        let label = UILabel()
        label.text = title
        label.font = Style.labelFont
        label.textColor = Style.labelTextColor
        
        let stack = UIStackView(arrangedSubviews: [imageView, label])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = Metrics.stackSpacing
        stack.isUserInteractionEnabled = false
        
        button.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: button.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: button.centerYAnchor)
        ])
    }
    
    private func createSettingsButton() {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = Metrics.cornerRadius
        
        if let customImage = UIImage(named: "me") {
            imageView.image = customImage
        } else {
            imageView.image = UIImage(systemName: "gear")
            imageView.tintColor = Style.buttonTintColor
        }
        
        let label = UILabel()
        label.text = "Settings"
        label.font = Style.labelFont
        label.textColor = Style.labelTextColor
        
        let stack = UIStackView(arrangedSubviews: [imageView, label])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = Metrics.stackSpacing
        stack.isUserInteractionEnabled = false
        
        settingsButton.addSubview(stack)
        
        stack.translatesAutoresizingMaskIntoConstraints = false
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageView.widthAnchor.constraint(equalToConstant: Metrics.imageSize),
            imageView.heightAnchor.constraint(equalToConstant: Metrics.imageSize),
            stack.centerXAnchor.constraint(equalTo: settingsButton.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: settingsButton.centerYAnchor)
        ])
    }
    
    private func setupConstraints() {
        [contactsButton, callsButton, chatsButton, settingsButton, separatorLine].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            separatorLine.topAnchor.constraint(equalTo: topAnchor),
            separatorLine.leadingAnchor.constraint(equalTo: leadingAnchor),
            separatorLine.trailingAnchor.constraint(equalTo: trailingAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: Metrics.separatorHeight),
                        
            contactsButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metrics.edgePadding),
            contactsButton.centerYAnchor.constraint(equalTo: centerYAnchor, constant: Metrics.centerOffset),
            
            settingsButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metrics.edgePadding),
            settingsButton.centerYAnchor.constraint(equalTo: centerYAnchor, constant: Metrics.centerOffset),
            
            callsButton.centerYAnchor.constraint(equalTo: centerYAnchor, constant: Metrics.centerOffset),
            callsButton.trailingAnchor.constraint(equalTo: centerXAnchor, constant: -Metrics.centerButtonOffset),
            
            chatsButton.centerYAnchor.constraint(equalTo: centerYAnchor, constant: Metrics.centerOffset),
            chatsButton.leadingAnchor.constraint(equalTo: centerXAnchor, constant: Metrics.centerButtonOffset),
            
            contactsButton.widthAnchor.constraint(equalToConstant: Metrics.buttonWidth),
            callsButton.widthAnchor.constraint(equalToConstant: Metrics.buttonWidth),
            chatsButton.widthAnchor.constraint(equalToConstant: Metrics.buttonWidth),
            settingsButton.widthAnchor.constraint(equalToConstant: Metrics.buttonWidth), 
        ])
    }
    
    
    @objc private func contactsTapped() { print("Contacts tapped") }
    @objc private func callsTapped() { print("Calls tapped") }
    @objc private func chatsTapped() { print("Chats tapped") }
    @objc private func settingsTapped() { print("Settings tapped") }
}
