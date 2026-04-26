//
//  CategoryPillView.swift
//  Akshara
//
//  Capsule-shaped genre filter pill with selected/unselected states.
//  Used in the horizontal filter bar on the dashboard.
//

import UIKit

// MARK: - CategoryPillView

final class CategoryPillView: UIControl {

    // MARK: - Properties

    var title: String = "" {
        didSet { titleLabel.text = title }
    }

    override var isSelected: Bool {
        didSet { updateAppearance(animated: true) }
    }

    // MARK: - UI Elements

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = AppTheme.Fonts.pill()
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
    }

    convenience init(title: String, isSelected: Bool = false) {
        self.init(frame: .zero)
        self.title = title
        self.titleLabel.text = title
        self.isSelected = isSelected
        updateAppearance(animated: false)
    }

    // MARK: - Setup

    private func setupViews() {
        layer.cornerRadius = AppTheme.Layout.pillCornerRadius
        layer.borderWidth = 1

        addSubview(titleLabel)

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: AppTheme.Layout.pillHeight),

            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: AppTheme.Layout.pillHorizontalPadding),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -AppTheme.Layout.pillHorizontalPadding),
        ])

        updateAppearance(animated: false)
    }

    // MARK: - Appearance

    private func updateAppearance(animated: Bool) {
        let update = {
            if self.isSelected {
                self.backgroundColor = AppTheme.Colors.pillSelected
                self.layer.borderColor = AppTheme.Colors.pillSelected.cgColor
                self.titleLabel.textColor = AppTheme.Colors.pillSelectedText
            } else {
                self.backgroundColor = AppTheme.Colors.background
                self.layer.borderColor = AppTheme.Colors.pillBorder.cgColor
                self.titleLabel.textColor = AppTheme.Colors.pillText
            }
        }

        if animated {
            UIView.animate(
                withDuration: AppTheme.Animation.defaultDuration,
                delay: 0,
                usingSpringWithDamping: AppTheme.Animation.springDamping,
                initialSpringVelocity: AppTheme.Animation.springVelocity,
                options: .allowUserInteraction,
                animations: update
            )
        } else {
            update()
        }
    }

    // MARK: - Touch Feedback

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        UIView.animate(withDuration: 0.15) {
            self.transform = .identity
        }
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesCancelled(touches, with: event)
        UIView.animate(withDuration: 0.15) {
            self.transform = .identity
        }
    }
}

// MARK: - CategoryPillCollectionViewCell

final class CategoryPillCollectionViewCell: UICollectionViewCell {

    static let reuseIdentifier = "CategoryPillCollectionViewCell"

    private let pillView = CategoryPillView()

    override var isSelected: Bool {
        didSet { pillView.isSelected = isSelected }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(pillView)
        pillView.translatesAutoresizingMaskIntoConstraints = false
        pillView.isUserInteractionEnabled = false // Let cell handle selection
        NSLayoutConstraint.activate([
            pillView.topAnchor.constraint(equalTo: contentView.topAnchor),
            pillView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            pillView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            pillView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(title: String, isSelected: Bool) {
        pillView.title = title
        pillView.isSelected = isSelected
    }
}
