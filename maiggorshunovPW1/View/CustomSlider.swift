import UIKit

final class CustomSlider: UIView {
    enum Constants {
        static let horizontalInset: CGFloat = 20
        static let verticalInset: CGFloat = 10
    }

    private let titleView = UILabel()
    private let slider = UISlider()

    var valueChanged: ((Double) -> Void)?

    var value: Double {
        get { Double(slider.value) }
        set { slider.value = Float(newValue) }
    }

    init(title: String, min: Double, max: Double) {
        super.init(frame: .zero)
        titleView.text = title
        slider.minimumValue = Float(min)
        slider.maximumValue = Float(max)
        slider.accessibilityLabel = title
        slider.addAction(UIAction { [weak self] _ in
            self?.sliderValueChanged()
        }, for: .valueChanged)
        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError()
    }

    private func configureUI() {
        backgroundColor = .white
        translatesAutoresizingMaskIntoConstraints = false
        titleView.textColor = .black
        for component in [slider, titleView] {
            component.translatesAutoresizingMaskIntoConstraints = false
            addSubview(component)
        }
        NSLayoutConstraint.activate([
            slider.centerXAnchor.constraint(equalTo: centerXAnchor),
            slider.topAnchor.constraint(equalTo: topAnchor, constant: Constants.verticalInset),
            slider.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalInset),
            titleView.topAnchor.constraint(equalTo: slider.bottomAnchor),
            titleView.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Constants.verticalInset),
            titleView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalInset)
        ])
    }

    private func sliderValueChanged() {
        valueChanged?(value)
    }
}
