import UIKit

final class WishMakerViewController: UIViewController {
    enum Constants {
        static let title = "WishMaker"
        static let description = "Change the background color."
        static let titleFont = UIFont.systemFont(ofSize: 32, weight: .bold)
        static let textColor = UIColor(red: 0.13, green: 0.10, blue: 0.22, alpha: 1)
        static let titleTop: CGFloat = 30
        static let horizontalInset: CGFloat = 20
        static let spacing: CGFloat = 20
        static let buttonHeight: CGFloat = 44
        static let stackRadius: CGFloat = 20
        static let stackBottom: CGFloat = -20
        static let buttonBottom: CGFloat = -40
        static let buttonRadius: CGFloat = 12
        static let buttonText = "My wishes"
        static let sliderMin = 0.0
        static let sliderMax = 1.0
        static let red = "Red"
        static let green = "Green"
        static let blue = "Blue"
        static let hideControls = "Hide color controls"
        static let showControls = "Show color controls"
        static let chooseColor = "Color picker"
        static let randomColor = "Random color"
    }

    private let titleView = UILabel()
    private let descriptionView = UILabel()
    private let toggleButton = UIButton(type: .system)
    private let addWishButton: UIButton = UIButton(type: .system)
    private let sliderStack = UIStackView()
    private let buttonStack = UIStackView()
    private let sliderRed = CustomSlider(title: Constants.red, min: Constants.sliderMin, max: Constants.sliderMax)
    private let sliderGreen = CustomSlider(title: Constants.green, min: Constants.sliderMin, max: Constants.sliderMax)
    private let sliderBlue = CustomSlider(title: Constants.blue, min: Constants.sliderMin, max: Constants.sliderMax)
    private var color = RGBColor(uiColor: .systemPink)

    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
        updateColor()
    }

    private func configureUI() {
        view.backgroundColor = .systemPink
        configureTitle()
        configureDescription()
        configureAddWishButton()
        configureSliders()
        configureButtons()
    }

    private func configureTitle() {
        titleView.translatesAutoresizingMaskIntoConstraints = false
        titleView.text = Constants.title
        titleView.font = Constants.titleFont
        titleView.textColor = Constants.textColor
        view.addSubview(titleView)
        NSLayoutConstraint.activate([
            titleView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.horizontalInset),
            titleView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: Constants.titleTop)
        ])
    }

    private func configureDescription() {
        descriptionView.translatesAutoresizingMaskIntoConstraints = false
        descriptionView.text = Constants.description
        descriptionView.textColor = Constants.textColor
        descriptionView.numberOfLines = .zero
        view.addSubview(descriptionView)
        NSLayoutConstraint.activate([
            descriptionView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            descriptionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.horizontalInset),
            descriptionView.topAnchor.constraint(equalTo: titleView.bottomAnchor, constant: Constants.spacing)
        ])
    }

    private func configureSliders() {
        sliderStack.translatesAutoresizingMaskIntoConstraints = false
        sliderStack.axis = .vertical
        sliderStack.layer.cornerRadius = Constants.stackRadius
        sliderStack.clipsToBounds = true
        view.addSubview(sliderStack)
        for slider in [sliderGreen, sliderBlue, sliderRed] {
            sliderStack.addArrangedSubview(slider)
        }
        NSLayoutConstraint.activate([
            sliderStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            sliderStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.horizontalInset),
            sliderStack.bottomAnchor.constraint(equalTo: addWishButton.topAnchor, constant: Constants.stackBottom)
        ])
        sliderRed.valueChanged = { [weak self] value in
            self?.color.red = value
            self?.updateColor()
        }
        sliderGreen.valueChanged = { [weak self] value in
            self?.color.green = value
            self?.updateColor()
        }
        sliderBlue.valueChanged = { [weak self] value in
            self?.color.blue = value
            self?.updateColor()
        }
    }

    private func configureAddWishButton() {
        addWishButton.translatesAutoresizingMaskIntoConstraints = false
        addWishButton.backgroundColor = .white
        addWishButton.setTitleColor(.systemPink, for: .normal)
        addWishButton.setTitle(Constants.buttonText, for: .normal)
        addWishButton.layer.cornerRadius = Constants.buttonRadius
        addWishButton.addTarget(self, action: #selector(addWishButtonPressed), for: .touchUpInside)
        view.addSubview(addWishButton)
        NSLayoutConstraint.activate([
            addWishButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight),
            addWishButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: Constants.buttonBottom),
            addWishButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.horizontalInset),
            addWishButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.horizontalInset)
        ])
    }

    @objc
    private func addWishButtonPressed() {
        present(WishStoringViewController(), animated: true)
    }

    private func configureButtons() {
        toggleButton.translatesAutoresizingMaskIntoConstraints = false
        toggleButton.configuration = buttonConfiguration(title: Constants.hideControls)
        toggleButton.addAction(UIAction { [weak self] _ in
            self?.toggleControls()
        }, for: .touchUpInside)
        view.addSubview(toggleButton)

        let pickerButton = UIButton(type: .system)
        pickerButton.configuration = buttonConfiguration(title: Constants.chooseColor)
        pickerButton.addAction(UIAction { [weak self] _ in
            self?.showColorPicker()
        }, for: .touchUpInside)

        let randomButton = UIButton(type: .system)
        randomButton.configuration = buttonConfiguration(title: Constants.randomColor)
        randomButton.addAction(UIAction { [weak self] _ in
            self?.color.randomize()
            self?.updateColor()
        }, for: .touchUpInside)

        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        buttonStack.spacing = Constants.spacing
        buttonStack.distribution = .fillEqually
        buttonStack.addArrangedSubview(pickerButton)
        buttonStack.addArrangedSubview(randomButton)
        view.addSubview(buttonStack)
        NSLayoutConstraint.activate([
            toggleButton.topAnchor.constraint(equalTo: descriptionView.bottomAnchor, constant: Constants.spacing),
            toggleButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.horizontalInset),
            toggleButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.horizontalInset),
            toggleButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight),
            buttonStack.topAnchor.constraint(equalTo: toggleButton.bottomAnchor, constant: Constants.spacing),
            buttonStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.horizontalInset),
            buttonStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.horizontalInset),
            buttonStack.heightAnchor.constraint(equalToConstant: Constants.buttonHeight)
        ])
    }

    private func buttonConfiguration(title: String) -> UIButton.Configuration {
        var configuration = UIButton.Configuration.filled()
        configuration.title = title
        configuration.baseBackgroundColor = .white
        configuration.baseForegroundColor = Constants.textColor
        return configuration
    }

    private func updateColor() {
        view.backgroundColor = color.uiColor
        sliderRed.value = color.red
        sliderGreen.value = color.green
        sliderBlue.value = color.blue
    }

    private func toggleControls() {
        sliderStack.isHidden.toggle()
        buttonStack.isHidden = sliderStack.isHidden
        toggleButton.configuration?.title = sliderStack.isHidden ? Constants.showControls : Constants.hideControls
    }

    private func showColorPicker() {
        let picker = UIColorPickerViewController()
        picker.supportsAlpha = false
        picker.selectedColor = color.uiColor
        picker.delegate = self
        present(picker, animated: true)
    }
}

extension WishMakerViewController: UIColorPickerViewControllerDelegate {
    func colorPickerViewControllerDidSelectColor(_ viewController: UIColorPickerViewController) {
        color = RGBColor(uiColor: viewController.selectedColor)
        updateColor()
    }
}
