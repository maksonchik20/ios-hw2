import UIKit

final class WrittenWishCell: UITableViewCell {
    static let reuseId = "WrittenWishCell"

    private enum Constants {
        static let backgroundColor = UIColor.clear
        static let wrapColor = UIColor.systemGray6
        static let wrapRadius: CGFloat = 10
        static let wrapVerticalInset: CGFloat = 8
        static let wrapHorizontalInset: CGFloat = 16
        static let labelInset: CGFloat = 12
    }

    private let wrap = UIView()
    private let wishLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError()
    }

    func configure(with wish: String) {
        wishLabel.text = wish
    }

    private func configureUI() {
        selectionStyle = .none
        backgroundColor = Constants.backgroundColor
        wrap.backgroundColor = Constants.wrapColor
        wrap.layer.cornerRadius = Constants.wrapRadius
        wishLabel.numberOfLines = .zero
        wishLabel.textAlignment = .center
        wrap.translatesAutoresizingMaskIntoConstraints = false
        wishLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(wrap)
        wrap.addSubview(wishLabel)
        NSLayoutConstraint.activate([
            wrap.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.wrapVerticalInset),
            wrap.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.wrapVerticalInset),
            wrap.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.wrapHorizontalInset),
            wrap.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.wrapHorizontalInset),
            wishLabel.topAnchor.constraint(equalTo: wrap.topAnchor, constant: Constants.labelInset),
            wishLabel.bottomAnchor.constraint(equalTo: wrap.bottomAnchor, constant: -Constants.labelInset),
            wishLabel.leadingAnchor.constraint(equalTo: wrap.leadingAnchor, constant: Constants.labelInset),
            wishLabel.trailingAnchor.constraint(equalTo: wrap.trailingAnchor, constant: -Constants.labelInset)
        ])
    }
}
