//
//  SectionHeaderView.swift
//  Akshara
//
//  Reusable section header with title and "See all" action link.
//  Used as supplementary view in collection view sections.
//

import UIKit

// MARK: - SectionHeaderView

final class SectionHeaderView: UICollectionReusableView {

    static let reuseIdentifier = "SectionHeaderView"

    // MARK: - Callback

    var onSeeAllTapped: (() -> Void)?

    // MARK: - UI Elements

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = AppTheme.Fonts.sectionTitle()
        label.textColor = AppTheme.Colors.primaryText
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var seeAllButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("See all", for: .normal)
        button.titleLabel?.font = AppTheme.Fonts.link()
        button.setTitleColor(AppTheme.Colors.accent, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(seeAllTapped), for: .touchUpInside)
        return button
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

    // MARK: - Setup

    private func setupViews() {
        addSubview(titleLabel)
        addSubview(seeAllButton)

        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),

            seeAllButton.trailingAnchor.constraint(equalTo: trailingAnchor),
            seeAllButton.centerYAnchor.constraint(equalTo: centerYAnchor),

            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: seeAllButton.leadingAnchor, constant: -12),
        ])
    }

    // MARK: - Configuration

    func configure(title: String, showSeeAll: Bool = true) {
        titleLabel.text = title
        seeAllButton.isHidden = !showSeeAll
    }

    // MARK: - Actions

    @objc private func seeAllTapped() {
        // Scale animation on tap
        UIView.animate(withDuration: 0.1, animations: {
            self.seeAllButton.transform = CGAffineTransform(scaleX: 0.92, y: 0.92)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.seeAllButton.transform = .identity
            }
        }
        onSeeAllTapped?()
    }
}
