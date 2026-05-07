//
//  DashboardViewController.swift
//  Akshara
//
//  Main dashboard screen with greeting header, category filter pills,
//  and horizontally-scrolling book sections.
//  Built entirely in code using UICollectionViewCompositionalLayout.
//

import UIKit

// MARK: - Dashboard Item (nonisolated for Sendable conformance with DiffableDataSource)

nonisolated enum DashboardItem: Hashable, Sendable {
    case header
    case category(Genre)
    case book(Book)
}

// MARK: - DashboardViewController

 class DashboardViewController: UIViewController {

    // MARK: - Properties

    private var selectedGenre: Genre = .all
    private var collectionView: UICollectionView!
    private var dataSource: UICollectionViewDiffableDataSource<String, DashboardItem>!

    // Section identifiers as strings for dynamic genre sections
    private let headerSectionID = "header"
    private let categorySectionID = "categories"
    private func bookSectionID(for genre: Genre) -> String { "books_\(genre.rawValue)" }

    // MARK: - Lifecycle
     
     private let coordinator = AudioImportCoordinator()
     private let importCoordinator = ImportAudiobookUseCase(storage: AudioFileStorage())


    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppTheme.Colors.background
        navigationController?.setNavigationBarHidden(true, animated: false)
        coordinator.delegate = self
        setupCollectionView()
        configureDataSource()
        applySnapshot()
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .darkContent
    }

    // MARK: - Collection View Setup

    private func setupCollectionView() {
        collectionView = UICollectionView(
            frame: view.bounds,
            collectionViewLayout: createLayout()
        )
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.delegate = self
        collectionView.contentInsetAdjustmentBehavior = .always

        // Register cells
        collectionView.register(HeaderCell.self, forCellWithReuseIdentifier: HeaderCell.reuseIdentifier)
        collectionView.register(CategoryPillCollectionViewCell.self, forCellWithReuseIdentifier: CategoryPillCollectionViewCell.reuseIdentifier)
        collectionView.register(BookCardCollectionViewCell.self, forCellWithReuseIdentifier: BookCardCollectionViewCell.reuseIdentifier)

        // Register supplementary
        collectionView.register(
            SectionHeaderView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SectionHeaderView.reuseIdentifier
        )

        view.addSubview(collectionView)
    }

    // MARK: - Compositional Layout

    private func createLayout() -> UICollectionViewCompositionalLayout {
        let layout = UICollectionViewCompositionalLayout { [weak self] sectionIndex, environment in
            guard let self = self else { return nil }

            let snapshot = self.dataSource.snapshot()
            let sectionID = snapshot.sectionIdentifiers[sectionIndex]

            if sectionID == self.headerSectionID {
                return self.createHeaderSection()
            } else if sectionID == self.categorySectionID {
                return self.createCategorySection()
            } else {
                return self.createBookSection()
            }
        }

        // Global spacing between sections
        let config = UICollectionViewCompositionalLayoutConfiguration()
        config.interSectionSpacing = AppTheme.Layout.sectionSpacing
        layout.configuration = config

        return layout
    }

    private func createHeaderSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(120)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(120)
        )
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = NSDirectionalEdgeInsets(
            top: 8, leading: AppTheme.Layout.horizontalPadding,
            bottom: 0, trailing: AppTheme.Layout.horizontalPadding
        )
        return section
    }

    private func createCategorySection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .estimated(80),
            heightDimension: .absolute(AppTheme.Layout.pillHeight)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(
            widthDimension: .estimated(80),
            heightDimension: .absolute(AppTheme.Layout.pillHeight)
        )
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.interGroupSpacing = AppTheme.Layout.pillSpacing
        section.contentInsets = NSDirectionalEdgeInsets(
            top: 0, leading: AppTheme.Layout.horizontalPadding,
            bottom: 0, trailing: AppTheme.Layout.horizontalPadding
        )
        return section
    }

    private func createBookSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .absolute(AppTheme.Layout.bookCardWidth),
            heightDimension: .estimated(AppTheme.Layout.bookCoverHeight + 50)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(
            widthDimension: .absolute(AppTheme.Layout.bookCardWidth),
            heightDimension: .estimated(AppTheme.Layout.bookCoverHeight + 50)
        )
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.interGroupSpacing = AppTheme.Layout.bookCardSpacing
        section.contentInsets = NSDirectionalEdgeInsets(
            top: 0, leading: AppTheme.Layout.horizontalPadding,
            bottom: 0, trailing: AppTheme.Layout.horizontalPadding
        )

        // Section header
        let headerSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(44)
        )
        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )
        section.boundarySupplementaryItems = [header]

        return section
    }
     

    // MARK: - Data Source

    private func configureDataSource() {
        dataSource = UICollectionViewDiffableDataSource<String, DashboardItem>(
            collectionView: collectionView
        ) { [weak self] collectionView, indexPath, item in
            switch item {
            case .header:
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: HeaderCell.reuseIdentifier,
                    for: indexPath
                ) as! HeaderCell
                cell.configure(userName: "Steve")
                cell.onImportTap = { [weak self] in
                    self?.didTapImportButton()
              
                }
              
                return cell

            case .category(let genre):
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: CategoryPillCollectionViewCell.reuseIdentifier,
                    for: indexPath
                ) as! CategoryPillCollectionViewCell
                cell.configure(title: genre.rawValue, isSelected: genre == self?.selectedGenre)
                return cell

            case .book(let book):
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: BookCardCollectionViewCell.reuseIdentifier,
                    for: indexPath
                ) as! BookCardCollectionViewCell
                cell.configure(with: BookCardView.ViewModel(
                    title: book.title,
                    author: book.author,
                    coverImageName: book.coverImageName ?? ""
                ))
                return cell
            }
        }

        // Supplementary view provider (section headers)
        dataSource.supplementaryViewProvider = { [weak self] collectionView, kind, indexPath in
            guard kind == UICollectionView.elementKindSectionHeader else { return nil }

            let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: SectionHeaderView.reuseIdentifier,
                for: indexPath
            ) as! SectionHeaderView

            let snapshot = self?.dataSource.snapshot()
            if let sectionID = snapshot?.sectionIdentifiers[indexPath.section] {
                // Extract genre name from section ID "books_Drama" -> "Drama"
                let genreName = sectionID.replacingOccurrences(of: "books_", with: "")
                header.configure(title: genreName)
                header.onSeeAllTapped = { [weak self] in
                    guard let genre = Genre(rawValue: genreName) else { return }
                    self?.onSeeAllNavigate(genre: genre)
                }
            }

            return header
        }
    }
     
     func onSeeAllNavigate(genre: Genre){
         let vc = CategoryBooksViewController(genre: genre)
         navigationController?.pushViewController(vc, animated: true)
     }

    // MARK: - Snapshot

    private func applySnapshot(animated: Bool = false) {
        var snapshot = NSDiffableDataSourceSnapshot<String, DashboardItem>()

        // 1. Header section
        snapshot.appendSections([headerSectionID])
        snapshot.appendItems([DashboardItem.header], toSection: headerSectionID)

        // 2. Categories section
        snapshot.appendSections([categorySectionID])
        let categoryItems = Genre.allCases.map { DashboardItem.category($0) }
        snapshot.appendItems(categoryItems, toSection: categorySectionID)

        // 3. Book sections per genre
        let repository = LocalFileRepository()
        let allBooks = (try? repository.fetchAllBooks()) ?? []
        let genres: [Genre] = Genre.allCases.filter { $0 != .all }
        
        let sections = genres.compactMap { genre -> BookSection? in
            let booksInGenre: [Book]
            if selectedGenre == .all {
                booksInGenre = allBooks.filter { $0.genre == genre }
            } else {
                guard genre == selectedGenre else { return nil }
                booksInGenre = allBooks.filter { $0.genre == genre }
            }
            guard !booksInGenre.isEmpty else { return nil }
            return BookSection(genre: genre, books: booksInGenre)
        }
        
        for section in sections {
            let sectionID = bookSectionID(for: section.genre)
            snapshot.appendSections([sectionID])
            let bookItems = section.books.map { DashboardItem.book($0) }
            snapshot.appendItems(bookItems, toSection: sectionID)
        }


        dataSource.apply(snapshot, animatingDifferences: animated)
    }
     
     
     func didTapImportButton(){
         coordinator.start(from: self)
     }
}

// MARK: - UICollectionViewDelegate

extension DashboardViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let item = dataSource.itemIdentifier(for: indexPath) else { return }

        switch item {
        case .category(let genre):
            guard genre != selectedGenre else { return }
            selectedGenre = genre
            applySnapshot(animated: true)

        case .book(let book):
            // Future: navigate to book detail
            print("Selected book: \(book.title)")

        default:
            break
        }
    }
}


extension DashboardViewController: AudioImportCoordinatorDelegate {
    func audioImportCoordinator(_ coordinator: AudioImportCoordinator, url: URL) {
        Task{
            do{
                _  = try await importCoordinator.execute(url: url)
                applySnapshot()
            }catch{
                
                print("error")
            }
        }
     
    }
    
    func audioImportCoordinatorDidCancel(_ coordinator: AudioImportCoordinator) {
        
    }
    
    func audioImportCoordinatorDidFail(_ coordinator: AudioImportCoordinator, error: any Error) {
        
    }
    
    
}

// MARK: - Header Cell

private final class HeaderCell: UICollectionViewCell {

    static let reuseIdentifier = "HeaderCell"
    var onImportTap : (() -> Void)?
    // MARK: - UI Elements

    private let avatarImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.backgroundColor = AppTheme.Colors.pillBackground
        iv.layer.cornerRadius = AppTheme.Layout.avatarSize / 2
        iv.image = UIImage(systemName: "person.crop.circle.fill")
        iv.tintColor = AppTheme.Colors.secondaryText
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let importButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
        button.setImage(UIImage(systemName: "square.and.arrow.down", withConfiguration: config), for: .normal)
        button.tintColor = AppTheme.Colors.primaryText
        button.backgroundColor = AppTheme.Colors.notificationBadge
        button.tintColor = .white
        button.layer.cornerRadius = AppTheme.Layout.notificationButtonSize / 2
        button.clipsToBounds = true
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    @objc private func importButtonTapped() {
        print("import button tapped")
        onImportTap?()
    }

    private let greetingLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let questionLabel: UILabel = {
        let label = UILabel()
        label.text = "What will you listen today?"
        label.font = AppTheme.Fonts.heading(size: 26)
        label.textColor = AppTheme.Colors.primaryText
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        importButton.addTarget(self, action: #selector(importButtonTapped), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupViews() {
        contentView.addSubview(avatarImageView)
        contentView.addSubview(importButton)
        contentView.addSubview(greetingLabel)
        contentView.addSubview(questionLabel)

        NSLayoutConstraint.activate([
            // Avatar — top left
            avatarImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            avatarImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            avatarImageView.widthAnchor.constraint(equalToConstant: AppTheme.Layout.avatarSize),
            avatarImageView.heightAnchor.constraint(equalToConstant: AppTheme.Layout.avatarSize),

            // Notification button — top right
            importButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            importButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            importButton.widthAnchor.constraint(equalToConstant: AppTheme.Layout.notificationButtonSize),
            importButton.heightAnchor.constraint(equalToConstant: AppTheme.Layout.notificationButtonSize),

            // Greeting — below avatar
            greetingLabel.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 20),
            greetingLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            greetingLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

            // Question — below greeting
            questionLabel.topAnchor.constraint(equalTo: greetingLabel.bottomAnchor, constant: 4),
            questionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            questionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            questionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
        ])
    }

    // MARK: - Configuration

    func configure(userName: String) {
        let greeting = NSMutableAttributedString()
        greeting.append(NSAttributedString(
            string: "Hey, ",
            attributes: [
                .font: AppTheme.Fonts.greeting(),
                .foregroundColor: AppTheme.Colors.primaryText,
            ]
        ))
        greeting.append(NSAttributedString(
            string: "\(userName)!",
            attributes: [
                .font: AppTheme.Fonts.greeting(),
                .foregroundColor: AppTheme.Colors.accent,
            ]
        ))
        greetingLabel.attributedText = greeting
    }
}
