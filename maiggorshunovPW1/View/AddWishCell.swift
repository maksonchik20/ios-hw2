import UIKit

final class AddWishCell: UITableViewCell {
    static let reuseId = "AddWishCell"

    private enum Constants {
        static let inset: CGFloat = 16
        static let spacing: CGFloat = 8
        static let textViewHeight: CGFloat = 100
        static let buttonHeight: CGFloat = 44
        static let textFont = UIFont.systemFont(ofSize: 17)
        static let backgroundColor = UIColor.clear
        static let inputBackgroundColor = UIColor.systemGray6
        static let textColor = UIColor.label
        static let buttonTitle = "Add wish"
    }

    private let textView = UITextView()
    private let addButton = UIButton(type: .system)

    var addWish: ((String) -> Void)?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError()
    }

    private func configureUI() {
        selectionStyle = .none
        backgroundColor = Constants.backgroundColor
        textView.font = Constants.textFont
        textView.textColor = Constants.textColor
        textView.backgroundColor = Constants.inputBackgroundColor
        addButton.setTitle(Constants.buttonTitle, for: .normal)
        addButton.addAction(UIAction { [weak self] _ in
            self?.submitWish()
        }, for: .touchUpInside)

        for component in [textView, addButton] {
            component.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(component)
        }
        NSLayoutConstraint.activate([
            textView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.inset),
            textView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.inset),
            textView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.inset),
            textView.heightAnchor.constraint(equalToConstant: Constants.textViewHeight),
            addButton.topAnchor.constraint(equalTo: textView.bottomAnchor, constant: Constants.spacing),
            addButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.inset),
            addButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.inset),
            addButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight),
            addButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.inset)
        ])
    }

    private func submitWish() {
        guard let addWish, let rawText = textView.text else { return }
        let text = rawText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        textView.text = nil
        endEditing(true)
        addWish(text)
    }
}
