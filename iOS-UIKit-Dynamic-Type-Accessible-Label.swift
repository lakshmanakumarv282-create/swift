import UIKit

final class ScaledGearValueLabel: UILabel {
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configure()
    }

    private func configure() {
        text = "Replacement value: ₹45,999"
        font = UIFontMetrics(forTextStyle: .headline).scaledFont(
            for: .systemFont(ofSize: 20, weight: .semibold)
        )
        adjustsFontForContentSizeCategory = true
        numberOfLines = 0
        isAccessibilityElement = true
        accessibilityLabel = "Gear replacement value"
        accessibilityHint = "Estimated replacement cost of the selected equipment"
    }
}

let valueLabel = ScaledGearValueLabel(frame: .zero)
precondition(valueLabel.adjustsFontForContentSizeCategory)
precondition(valueLabel.isAccessibilityElement)
