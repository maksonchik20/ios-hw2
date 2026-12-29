import UIKit

final class WishStoringViewController: UIViewController {
    private enum Constants {
        static let tableOffset: CGFloat = 20
        static let tableCornerRadius: CGFloat = 16
        static let sectionCount = 2
        static let wishesSection = 0
        static let addSection = 1
        static let addRowCount = 1
        static let wishesKey = "wishes"
        static let delete = "Delete"
        static let edit = "Edit"
        static let share = "Share"
        static let editTitle = "Edit wish"
        static let save = "Save"
        static let cancel = "Cancel"
    }

    private let table: UITableView = UITableView(frame: .zero)
    private let defaults: UserDefaults = UserDefaults.standard
    private var wishArray: [String] = [] {
        didSet {
            defaults.set(wishArray, forKey: Constants.wishesKey)
            table.reloadData()
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        wishArray = defaults.stringArray(forKey: Constants.wishesKey) ?? []
        configureTable()
        sheetPresentationController?.prefersGrabberVisible = true
    }

    private func configureTable() {
        table.translatesAutoresizingMaskIntoConstraints = false
        table.backgroundColor = .red
        table.separatorStyle = .none
        table.dataSource = self
        table.delegate = self
        table.layer.cornerRadius = Constants.tableCornerRadius
        table.keyboardDismissMode = .onDrag
        table.register(WrittenWishCell.self, forCellReuseIdentifier: WrittenWishCell.reuseId)
        table.register(AddWishCell.self, forCellReuseIdentifier: AddWishCell.reuseId)
        view.addSubview(table)
        NSLayoutConstraint.activate([
            table.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: Constants.tableOffset),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.tableOffset),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.tableOffset),
            table.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor, constant: -Constants.tableOffset)
        ])
    }

    private func editWish(at indexPath: IndexPath) {
        let alert = UIAlertController(title: Constants.editTitle, message: nil, preferredStyle: .alert)
        alert.addTextField { [weak self] field in
            field.text = self?.wishArray[indexPath.row]
        }
        alert.addAction(UIAlertAction(title: Constants.cancel, style: .cancel))
        alert.addAction(UIAlertAction(title: Constants.save, style: .default) { [weak self, weak alert] _ in
            guard let text = alert?.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines),
                  !text.isEmpty else { return }
            self?.wishArray[indexPath.row] = text
        })
        present(alert, animated: true)
    }

    private func shareWish(at indexPath: IndexPath) {
        let activity = UIActivityViewController(activityItems: [wishArray[indexPath.row]], applicationActivities: nil)
        let source: UIView = table.cellForRow(at: indexPath) ?? table
        activity.popoverPresentationController?.sourceView = source
        activity.popoverPresentationController?.sourceRect = source.bounds
        present(activity, animated: true)
    }
}

// MARK: - UITableViewDataSource
extension WishStoringViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        Constants.sectionCount
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        section == Constants.wishesSection ? wishArray.count : Constants.addRowCount
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == Constants.addSection {
            let cell = tableView.dequeueReusableCell(withIdentifier: AddWishCell.reuseId, for: indexPath)
            guard let addCell = cell as? AddWishCell else { return cell }
            addCell.addWish = { [weak self] wish in
                self?.wishArray.append(wish)
            }
            return addCell
        }
        let cell = tableView.dequeueReusableCell(withIdentifier: WrittenWishCell.reuseId, for: indexPath)
        guard let wishCell = cell as? WrittenWishCell else { return cell }
        wishCell.configure(with: wishArray[indexPath.row])
        return wishCell
    }
}

// MARK: - UITableViewDelegate
extension WishStoringViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        guard indexPath.section == Constants.wishesSection else { return nil }
        let delete = UIContextualAction(style: .destructive, title: Constants.delete) { [weak self] _, _, completion in
            self?.wishArray.remove(at: indexPath.row)
            completion(true)
        }
        let edit = UIContextualAction(style: .normal, title: Constants.edit) { [weak self] _, _, completion in
            self?.editWish(at: indexPath)
            completion(true)
        }
        let share = UIContextualAction(style: .normal, title: Constants.share) { [weak self] _, _, completion in
            self?.shareWish(at: indexPath)
            completion(true)
        }
        let configuration = UISwipeActionsConfiguration(actions: [delete, edit, share])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
}
