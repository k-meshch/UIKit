//
//  HeaderView.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

// upper part of main screen
import UIKit

class HeaderView: UIView {
    private let editButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    private let newMessageButton = UIButton(type: .system)
    private let searchBarButton = UIButton(type: .system)
    
    private enum Metrics {
        static let imageLeftInset: CGFloat = 10
        static let titleLeftInset: CGFloat = 15
        static let editButtonLeading: CGFloat = 16
        static let newMessageButtonTrailing: CGFloat = -16
        static let searchBarLeading: CGFloat = 12
        static let searchBarTrailing: CGFloat = -12
        static let searchBarTopSpacing: CGFloat = 8
        static let searchBarHeight: CGFloat = 34
    }
    
    private enum Style {
        static let titleLabelFont = UIFont.systemFont(ofSize: 16, weight: .medium)
        static let EditButtonFont = UIFont.systemFont(ofSize: 12, weight: .regular)
        static let searchBarBackgroundColor = UIColor(white: 0.95, alpha: 1)
        static let searchBarConerRadius: CGFloat = 12
        static let searchBarTitleFont = UIFont.systemFont(ofSize: 14, weight: .regular)
        static let SizeOfMagnifyingGlass: CGFloat = 10
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupEditButton() {
        editButton.setTitle ("Edit", for: .normal)
        editButton.addTarget(self, action: #selector(editButtonTapped), for: .touchUpInside)
    }
    
    private func setuptitleLabel() {
        titleLabel.text = "Chats"
        titleLabel.font = Style.titleLabelFont
        titleLabel.textAlignment = .center
    }
    
    private func setupNewMessageButton() {
        let image = UIImage(systemName: "square.and.pencil")?
            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 14))
        
        newMessageButton.setImage(image, for: .normal)
        newMessageButton.addTarget(self, action: #selector(newMessageButtonTapped), for: .touchUpInside)
    }
    
    private func setupSearchBarButton() {
        searchBarButton.backgroundColor = Style.searchBarBackgroundColor
        searchBarButton.layer.cornerRadius = Style.searchBarConerRadius
        searchBarButton.setTitle(" Search for messages or users", for: .normal)
        
        searchBarButton.setTitleColor(.gray, for: .normal)
        searchBarButton.titleLabel?.font = Style.searchBarTitleFont
        searchBarButton.contentHorizontalAlignment = .leading
        
        let icon = UIImage(systemName: "magnifyingglass")? .withConfiguration(UIImage.SymbolConfiguration(pointSize: Style.SizeOfMagnifyingGlass, weight: .regular))
        
        searchBarButton.setImage(icon, for: .normal)
        searchBarButton.tintColor = .gray
        
        searchBarButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: Metrics.imageLeftInset, bottom: 0, right: 0)
        searchBarButton.titleEdgeInsets = UIEdgeInsets(top: 0, left: Metrics.titleLeftInset, bottom: 0, right: 0)
        
        searchBarButton.addTarget(self, action: #selector(searchBarButtonTapped), for: .touchUpInside)
    }
    
    private func setUpView() {
        addSubview(editButton)
        addSubview(titleLabel)
        addSubview(newMessageButton)
        addSubview(searchBarButton)
    }
    
    
    private func setUpConstraints() {
        editButton.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        newMessageButton.translatesAutoresizingMaskIntoConstraints = false
        searchBarButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
                editButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metrics.editButtonLeading),
                editButton.topAnchor.constraint(equalTo: topAnchor),

                newMessageButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Metrics.newMessageButtonTrailing),
                newMessageButton.centerYAnchor.constraint(equalTo: editButton.centerYAnchor),

                titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
                titleLabel.centerYAnchor.constraint(equalTo: editButton.centerYAnchor),

                searchBarButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metrics.searchBarLeading),
                searchBarButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Metrics.searchBarTrailing),
                searchBarButton.topAnchor.constraint(equalTo: editButton.bottomAnchor, constant: Metrics.searchBarTopSpacing),
                searchBarButton.heightAnchor.constraint(equalToConstant: Metrics.searchBarHeight),
                searchBarButton.bottomAnchor.constraint(equalTo: bottomAnchor)
            ])
    }
    
    private func setup() {
        setupEditButton()
        setuptitleLabel()
        setupNewMessageButton()
        setupSearchBarButton()
        setUpView()
        setUpConstraints()
    }
    
    @objc func editButtonTapped() {
        print("Edit is tapped")
    }
    
    @objc func newMessageButtonTapped() {
        print("New message is tapped")
    }
    
    @objc func searchBarButtonTapped() {
        print("Search bar is tapped")
    }
}
