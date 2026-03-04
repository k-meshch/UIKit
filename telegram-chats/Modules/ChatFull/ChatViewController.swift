//
//  ChatViewContoller.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//

// resposible for UI of fully open chat and it's interaction with the user
import UIKit

final class ChatViewController: UIViewController {

    enum Style {
        static let backgroundColor: UIColor = .systemBackground
        static let chatBackgroundColor = UIColor(
            red: 235 / 255,
            green: 244 / 255,
            blue: 250 / 255,
            alpha: 1
        )
    }

    enum Metrics {
        static let estimatedRowHeight: CGFloat = 60
    }
    
    
    private let viewModel: ChatViewModel

    private let headerView = ChatHeaderView()
    private let tableView = UITableView()
    private let inputBar = InputBar()

    init(viewModel: ChatViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        viewModel.load()
    }

    // MARK: - setup UI

    private func setupUI() {
        view.backgroundColor = Style.backgroundColor
        navigationController?.setNavigationBarHidden(true, animated: false)

        headerView.backButton.addTarget(
            self,
            action: #selector(backTapped),
            for: .touchUpInside
        )

        tableView.backgroundColor = Style.chatBackgroundColor
        tableView.separatorStyle = .none
        tableView.allowsSelection = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(MessageCell.self, forCellReuseIdentifier: "MessageCell")
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = Metrics.estimatedRowHeight

        // stubs
        inputBar.onAttachTapped = { }
        inputBar.onMicTapped = { }
        inputBar.onSendTapped = { _ in }

        [headerView, inputBar, tableView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            inputBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            inputBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            inputBar.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            tableView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: inputBar.topAnchor)
        ])
    }

    // MARK: - bind ViewModel

    private func bindViewModel() {
        viewModel.onHeaderUpdated = { [weak self] header in
            guard let self else { return }
            self.headerView.configure(
                title: header.title,
                avatarImage: UIImage(named: header.avatarImageName)
            )
        }

        viewModel.onMessagesUpdated = { [weak self] _ in
            guard let self else { return }
            self.tableView.reloadData()

            let last = self.viewModel.messages.count - 1
            if last >= 0 {
                self.tableView.scrollToRow(
                    at: IndexPath(row: last, section: 0),
                    at: .bottom,
                    animated: false
                )
            }
        }
    }

    @objc private func backTapped() {
        navigationController?.popViewController(animated: true)
    }
}

extension ChatViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.messages.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "MessageCell",
            for: indexPath
        ) as? MessageCell else {
            return UITableViewCell()
        }

        cell.configure(with: viewModel.messages[indexPath.row])
        return cell
    }
}
