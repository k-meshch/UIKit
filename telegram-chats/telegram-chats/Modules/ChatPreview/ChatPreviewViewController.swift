//
//  Untitled.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

final class ChatPreviewViewController: UIViewController {

    // MARK: - Style

    enum Style {
        static let blurEffect: UIBlurEffect = UIBlurEffect(style: .systemMaterial)

        static let dimColor: UIColor = UIColor.black.withAlphaComponent(0.12)

        static let shadowColor: CGColor = UIColor.black.cgColor
        static let shadowOpacity: Float = 0.18
        static let previewBackgroundColor: UIColor = .systemBackground

        static let previewCornerCurve: CALayerCornerCurve = .continuous

        static let chatBackgroundColor = UIColor(
            red: 235 / 255,
            green: 244 / 255,
            blue: 250 / 255,
            alpha: 1
        )

        static let messageCellReuseId = "MessageCell"
    }

    // MARK: - Metrics

    enum Metrics {
        static let shadowRadius: CGFloat = 18
        static let shadowOffset = CGSize(width: 0, height: 10)

        static let previewCornerRadius: CGFloat = 14

        static let estimatedRowHeight: CGFloat = 60

        static let sideInset: CGFloat = 2
        static let horizontalInset: CGFloat = 12
        static let verticalInset: CGFloat = 12
    }

    // MARK: - Properties

    private let viewModel: ChatPreviewViewModel
    private let sourceRect: CGRect?

    // background blurred
    private let blurView = UIVisualEffectView(effect: Style.blurEffect)
    private let dimView = UIView()

    // shadow wrapper + rounded preview
    private let shadowContainer = UIView()
    private let previewContainer = UIView()

    private let headerView = ChatHeaderView()
    private let tableView = UITableView()
    private let actionsView = ChatPreviewActionsView()

    init(viewModel: ChatPreviewViewModel, sourceRect: CGRect? = nil) {
        self.viewModel = viewModel
        self.sourceRect = sourceRect
        super.init(nibName: nil, bundle: nil)

        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bind()
        viewModel.load()
    }

    private func setupUI() {
        view.backgroundColor = .clear

        // blur
        blurView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(blurView)
        NSLayoutConstraint.activate([
            blurView.topAnchor.constraint(equalTo: view.topAnchor),
            blurView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            blurView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            blurView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        // dim over blur
        dimView.backgroundColor = Style.dimColor
        dimView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(dimView)
        NSLayoutConstraint.activate([
            dimView.topAnchor.constraint(equalTo: view.topAnchor),
            dimView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            dimView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            dimView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        // tap outside -> dismiss
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissSelf))
        dimView.addGestureRecognizer(tap)

        // shadow container
        shadowContainer.translatesAutoresizingMaskIntoConstraints = false
        shadowContainer.backgroundColor = .clear
        shadowContainer.layer.shadowColor = Style.shadowColor
        shadowContainer.layer.shadowOpacity = Style.shadowOpacity
        shadowContainer.layer.shadowRadius = Metrics.shadowRadius
        shadowContainer.layer.shadowOffset = Metrics.shadowOffset
        view.addSubview(shadowContainer)

        // preview container (rounded)
        previewContainer.translatesAutoresizingMaskIntoConstraints = false
        previewContainer.backgroundColor = Style.previewBackgroundColor
        previewContainer.layer.cornerRadius = Metrics.previewCornerRadius
        previewContainer.layer.cornerCurve = Style.previewCornerCurve
        previewContainer.clipsToBounds = true
        shadowContainer.addSubview(previewContainer)

        NSLayoutConstraint.activate([
            previewContainer.topAnchor.constraint(equalTo: shadowContainer.topAnchor),
            previewContainer.leadingAnchor.constraint(equalTo: shadowContainer.leadingAnchor),
            previewContainer.trailingAnchor.constraint(equalTo: shadowContainer.trailingAnchor),
            previewContainer.bottomAnchor.constraint(equalTo: shadowContainer.bottomAnchor)
        ])

        // Header
        headerView.backButton.isHidden = true
        headerView.translatesAutoresizingMaskIntoConstraints = false
        previewContainer.addSubview(headerView)

        // Table
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = Style.chatBackgroundColor
        tableView.separatorStyle = .none
        tableView.allowsSelection = false
        tableView.dataSource = self
        tableView.register(MessageCell.self, forCellReuseIdentifier: Style.messageCellReuseId)
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = Metrics.estimatedRowHeight
        previewContainer.addSubview(tableView)

        // Actions
        actionsView.translatesAutoresizingMaskIntoConstraints = false
        actionsView.onAction = { action in
            print("\(action.rawValue) is tapped")
        }
        view.addSubview(actionsView)

        NSLayoutConstraint.activate([
            actionsView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Metrics.horizontalInset),
            actionsView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Metrics.horizontalInset),
            actionsView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Metrics.verticalInset),

            shadowContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            shadowContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Metrics.sideInset),
            shadowContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Metrics.sideInset),
            shadowContainer.bottomAnchor.constraint(equalTo: actionsView.topAnchor, constant: -Metrics.verticalInset),

            headerView.topAnchor.constraint(equalTo: previewContainer.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: previewContainer.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: previewContainer.trailingAnchor),

            tableView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: previewContainer.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: previewContainer.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: previewContainer.bottomAnchor)
        ])
    }

    private func bind() {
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

    @objc private func dismissSelf() {
        dismiss(animated: false)
    }
}

extension ChatPreviewViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.messages.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: Style.messageCellReuseId,
            for: indexPath
        ) as? MessageCell else {
            return UITableViewCell()
        }
        cell.configure(with: viewModel.messages[indexPath.row])
        return cell
    }
}
