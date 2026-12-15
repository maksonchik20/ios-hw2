import UIKit

struct RGBColor {
    enum Constants {
        static let range = 0.0...1.0
        static let alpha = 1.0
    }

    var red: Double
    var green: Double
    var blue: Double

    var uiColor: UIColor {
        UIColor(red: red, green: green, blue: blue, alpha: Constants.alpha)
    }

    init(uiColor: UIColor) {
        var red: CGFloat = .zero
        var green: CGFloat = .zero
        var blue: CGFloat = .zero
        uiColor.getRed(&red, green: &green, blue: &blue, alpha: nil)
        self.red = Double(red)
        self.green = Double(green)
        self.blue = Double(blue)
    }

    mutating func randomize() {
        red = Double.random(in: Constants.range)
        green = Double.random(in: Constants.range)
        blue = Double.random(in: Constants.range)
    }
}
