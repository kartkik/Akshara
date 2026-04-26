//
//  BookCardView.swift
//  Akshara
//
//  Reusable book card component displaying a cover image, title, and author.
//  Used in horizontal scrolling sections on the dashboard.
//

import UIKit

// MARK: - BookCardView

final class BookCardView: UIView {

    // MARK: - ViewModel

    struct ViewModel {
        let title: String
        let author: String
        let coverImageName: String
    }

    // MARK: - UI Elements

    private let coverImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = AppTheme.Layout.cardCornerRadius
        iv.backgroundColor = AppTheme.Colors.pillBackground
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let coverShadowContainer: UIView = {
        let v = UIView()
        v.backgroundColor = .clear
        v.layer.shadowColor = AppTheme.Colors.shadow.cgColor
        v.layer.shadowOffset = AppTheme.Layout.shadowOffset
        v.layer.shadowRadius = AppTheme.Layout.shadowRadius
        v.layer.shadowOpacity = AppTheme.Layout.shadowOpacity
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = AppTheme.Fonts.body()
        label.textColor = AppTheme.Colors.primaryText
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let authorLabel: UILabel = {
        let label = UILabel()
        label.font = AppTheme.Fonts.caption()
        label.textColor = AppTheme.Colors.secondaryText
        label.numberOfLines = 1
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

    // MARK: - Setup

    private func setupViews() {
        addSubview(coverShadowContainer)
        coverShadowContainer.addSubview(coverImageView)
        addSubview(titleLabel)
        addSubview(authorLabel)

        NSLayoutConstraint.activate([
            // Shadow container
            coverShadowContainer.topAnchor.constraint(equalTo: topAnchor),
            coverShadowContainer.leadingAnchor.constraint(equalTo: leadingAnchor),
            coverShadowContainer.trailingAnchor.constraint(equalTo: trailingAnchor),
            coverShadowContainer.heightAnchor.constraint(equalToConstant: AppTheme.Layout.bookCoverHeight),

            // Cover image fills shadow container
            coverImageView.topAnchor.constraint(equalTo: coverShadowContainer.topAnchor),
            coverImageView.leadingAnchor.constraint(equalTo: coverShadowContainer.leadingAnchor),
            coverImageView.trailingAnchor.constraint(equalTo: coverShadowContainer.trailingAnchor),
            coverImageView.bottomAnchor.constraint(equalTo: coverShadowContainer.bottomAnchor),

            // Title below cover
            titleLabel.topAnchor.constraint(equalTo: coverShadowContainer.bottomAnchor, constant: 10),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),

            // Author below title
            authorLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 3),
            authorLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            authorLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            authorLabel.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor),
        ])
    }

    // MARK: - Configuration

    func configure(with viewModel: ViewModel) {
        coverImageView.image = UIImage(named: viewModel.coverImageName)
        titleLabel.text = viewModel.title
        authorLabel.text = viewModel.author
    }

    // MARK: - Layout

    override func layoutSubviews() {
        super.layoutSubviews()
        coverShadowContainer.layer.shadowPath = UIBezierPath(
            roundedRect: coverShadowContainer.bounds,
            cornerRadius: AppTheme.Layout.cardCornerRadius
        ).cgPath
    }
}

// MARK: - BookCardCollectionViewCell

final class BookCardCollectionViewCell: UICollectionViewCell {

    static let reuseIdentifier = "BookCardCollectionViewCell"

    private let bookCardView = BookCardView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(bookCardView)
        bookCardView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            bookCardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            bookCardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            bookCardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            bookCardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with viewModel: BookCardView.ViewModel) {
        bookCardView.configure(with: viewModel)
    }
}
