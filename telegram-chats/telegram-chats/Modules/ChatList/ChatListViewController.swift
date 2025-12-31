//
//  Untitled.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

protocol ChatListViewControllerDelegate: AnyObject {
    func didSelectChat(chatId: String)
}

final class ChatListViewController: UIViewController {

    enum Style {
        static let backgroundColor: UIColor = .white

        static let unreadBackgroundColor: UIColor = .systemBlue
        static let pinBackgroundColor: UIColor = .systemOrange
        static let muteBackgroundColor: UIColor = .systemGray
        static let deleteBackgroundColor: UIColor = .systemRed
        static let archiveBackgroundColor: UIColor = .systemGray2

        static let unreadIconName = "envelope.badge"
        static let pinIconName = "pin.fill"
        static let muteIconName = "speaker.slash.fill"
        static let deleteIconName = "trash.fill"
        static let archiveIconName = "archivebox.fill"

        static let chatCellReuseId = "ChatCell"
    }

    enum Metrics {
        static let longPressMinimumDuration: TimeInterval = 0.25

        static let headerHeight: CGFloat = 60
        static let tabBarHeight: CGFloat = 90

        static let rowHeight: CGFloat = 80
        static let estimatedRowHeight: CGFloat = 80
    }

    private let headerView = HeaderView()
    private let tabBar = TabBar()
    private let tableView = UITableView()

    private let viewModel: ChatListViewModel
    weak var delegate: ChatListViewControllerDelegate?

    private var previewVC: ChatPreviewViewController?

    private lazy var longPressGR: UILongPressGestureRecognizer = {
        let gr = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        gr.minimumPressDuration = Metrics.longPressMinimumDuration
        gr.cancelsTouchesInView = true // long press shouldn't trigger didSelect
        return gr
    }()

    init(viewModel: ChatListViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .fullScreen
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Style.backgroundColor

        setupHeaderView()
        setupTabBar()
        setupTableView()
        bindViewModel()

        tableView.addGestureRecognizer(longPressGR)
    }

    // MARK: - setup Header

    private func setupHeaderView() {
        view.addSubview(headerView)
        headerView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: Metrics.headerHeight)
        ])
    }

    // MARK: - setup TabBar

    private func setupTabBar() {
        view.addSubview(tabBar)
        tabBar.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tabBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabBar.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tabBar.heightAnchor.constraint(equalToConstant: Metrics.tabBarHeight)
        ])
    }

    // MARK: - setup TableView

    private func setupTableView() {
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: tabBar.topAnchor)
        ])

        tableView.dataSource = self
        tableView.delegate = self

        tableView.register(ChatTableViewCell.self, forCellReuseIdentifier: Style.chatCellReuseId)
        tableView.separatorStyle = .none
        tableView.rowHeight = Metrics.rowHeight
        tableView.estimatedRowHeight = Metrics.estimatedRowHeight
    }

    // MARK: - bind ViewModel

    private func bindViewModel() {
        viewModel.onDataUpdated = { [weak self] _ in
            self?.tableView.reloadData()
        }
    }

    // MARK: - long press preview

    @objc private func handleLongPress(_ gr: UILongPressGestureRecognizer) {
        let point = gr.location(in: tableView)

        switch gr.state {
        case .began:
            guard previewVC == nil else { return }
            guard let indexPath = tableView.indexPathForRow(at: point) else { return }

            let chat = viewModel.chat(at: indexPath.row)

            let cellRectInTable = tableView.rectForRow(at: indexPath)
            let cellRectInSelf = tableView.convert(cellRectInTable, to: view)

            let vm = ChatPreviewViewModel(chatId: chat.id)
            let vc = ChatPreviewViewController(viewModel: vm, sourceRect: cellRectInSelf)

            previewVC = vc
            present(vc, animated: false)

        case .ended, .cancelled, .failed:
            dismissPreviewIfNeeded()

        default:
            break
        }
    }

    private func dismissPreviewIfNeeded() {
        guard let vc = previewVC else { return }
        previewVC = nil
        vc.dismiss(animated: false)
    }

    // MARK: - swipe helpers

    private func makeSwipeAction(
        title: String,
        systemImageName: String,
        style: UIContextualAction.Style,
        backgroundColor: UIColor,
        handler: @escaping () -> Void
    ) -> UIContextualAction {

        let action = UIContextualAction(style: style, title: title) { _, _, completion in
            handler()
            completion(true)
        }
        action.image = UIImage(systemName: systemImageName)
        action.backgroundColor = backgroundColor
        return action
    }
}

extension ChatListViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfChats
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: Style.chatCellReuseId,
            for: indexPath
        ) as? ChatTableViewCell else {
            return UITableViewCell()
        }

        let chat = viewModel.chat(at: indexPath.row)
        let dateString = viewModel.dateString(for: chat)
        cell.configure(with: chat, dateString: dateString)

        return cell
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        if previewVC != nil {
            tableView.deselectRow(at: indexPath, animated: true)
            return
        }

        tableView.deselectRow(at: indexPath, animated: true)
        let chat = viewModel.chat(at: indexPath.row)
        delegate?.didSelectChat(chatId: chat.id)
    }

    // MARK: - Swipe Right (Leading): Unread + Pin

    func tableView(_ tableView: UITableView,
                   leadingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {

        let unread = makeSwipeAction(
            title: "Unread",
            systemImageName: Style.unreadIconName,
            style: .normal,
            backgroundColor: Style.unreadBackgroundColor
        ) {
            print("unread is tapped")
        }

        let pin = makeSwipeAction(
            title: "Pin",
            systemImageName: Style.pinIconName,
            style: .normal,
            backgroundColor: Style.pinBackgroundColor
        ) {
            print("pin is tapped")
        }

        let config = UISwipeActionsConfiguration(actions: [unread, pin])
        config.performsFirstActionWithFullSwipe = false
        return config
    }

    // MARK: - Swipe Left (Trailing): Mute + Delete + Archive

    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {

        let mute = makeSwipeAction(
            title: "Mute",
            systemImageName: Style.muteIconName,
            style: .normal,
            backgroundColor: Style.muteBackgroundColor
        ) {
            print("mute is tapped")
        }

        let delete = makeSwipeAction(
            title: "Delete",
            systemImageName: Style.deleteIconName,
            style: .destructive,
            backgroundColor: Style.deleteBackgroundColor
        ) {
            print("delete is tapped")
        }

        let archive = makeSwipeAction(
            title: "Archive",
            systemImageName: Style.archiveIconName,
            style: .normal,
            backgroundColor: Style.archiveBackgroundColor
        ) {
            print("archive is tapped")
        }

        let config = UISwipeActionsConfiguration(actions: [delete, mute, archive])
        config.performsFirstActionWithFullSwipe = false
        return config
    }
}
