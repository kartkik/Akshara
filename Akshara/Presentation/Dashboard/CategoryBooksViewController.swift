////
////  CategoryBooksViewController.swift
////  Akshara
////
////
//
import UIKit
//
//final class CategoryBooksViewController: UIViewController {
//
//    private let genre: Genre
//    private let allBooks: [Book]
//    private var filteredBooks: [Book]
//
//    private lazy var searchController: UISearchController = {
//        let controller = UISearchController(searchResultsController: nil)
//        controller.obscuresBackgroundDuringPresentation = false
//        controller.searchBar.placeholder = "Search \(genre.rawValue) books"
//        controller.searchResultsUpdater = self
//        return controller
//    }()
//
//    private lazy var tableView: UITableView = {
//        let tableView = UITableView(frame: .zero, style: .plain)
//        tableView.translatesAutoresizingMaskIntoConstraints = false
//        tableView.backgroundColor = AppTheme.Colors.background
//        tableView.separatorColor = AppTheme.Colors.separator
//        tableView.rowHeight = 96
//        tableView.keyboardDismissMode = .onDrag
//        tableView.dataSource = self
//        tableView.delegate = self
//        tableView.register(BookListCell.self, forCellReuseIdentifier: BookListCell.reuseIdentifier)
//        return tableView
//    }()
//
//    init(genre: Genre) {
//        self.genre = genre
//        self.allBooks = Book.sampleBooks.filter { $0.genre == genre }
//        self.filteredBooks = self.allBooks
//        super.init(nibName: nil, bundle: nil)
//    }
//
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = AppTheme.Colors.background
//        navigationItem.title = genre.rawValue
//        navigationItem.searchController = searchController
//        navigationItem.hidesSearchBarWhenScrolling = false
//        navigationController?.navigationBar.prefersLargeTitles = false
//        navigationController?.setNavigationBarHidden(false, animated: false)
//        definesPresentationContext = true
//        setupViews()
//    }
//
//    private func setupViews() {
//        view.addSubview(tableView)
//
//        NSLayoutConstraint.activate([
//            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
//            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//        ])
//    }
//
//    private func applySearch(query: String?) {
//        let trimmedQuery = query?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
//        guard !trimmedQuery.isEmpty else {
//            filteredBooks = allBooks
//            tableView.reloadData()
//            return
//        }
//
//        filteredBooks = allBooks.filter { book in
//            book.title.localizedCaseInsensitiveContains(trimmedQuery)
//                || book.author.localizedCaseInsensitiveContains(trimmedQuery)
//        }
//        tableView.reloadData()
//    }
//}
//
//extension CategoryBooksViewController: UITableViewDataSource {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        filteredBooks.count
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = tableView.dequeueReusableCell(
//            withIdentifier: BookListCell.reuseIdentifier,
//            for: indexPath
//        ) as! BookListCell
//        cell.configure(with: filteredBooks[indexPath.row])
//        return cell
//    }
//}
//
//extension CategoryBooksViewController: UITableViewDelegate {
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        tableView.deselectRow(at: indexPath, animated: true)
//    }
//}
//
//extension CategoryBooksViewController: UISearchResultsUpdating {
//    func updateSearchResults(for searchController: UISearchController) {
//        applySearch(query: searchController.searchBar.text)
//    }
//}
//
//private final class BookListCell: UITableViewCell {
//
//    static let reuseIdentifier = "BookListCell"
//
//    private let coverImageView: UIImageView = {
//        let imageView = UIImageView()
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        imageView.contentMode = .scaleAspectFill
//        imageView.clipsToBounds = true
//        imageView.layer.cornerRadius = 12
//        imageView.backgroundColor = AppTheme.Colors.pillBackground
//        return imageView
//    }()
//
//    private let titleLabel: UILabel = {
//        let label = UILabel()
//        label.translatesAutoresizingMaskIntoConstraints = false
//        label.font = AppTheme.Fonts.body(size: 16)
//        label.textColor = AppTheme.Colors.primaryText
//        label.numberOfLines = 2
//        return label
//    }()
//
//    private let authorLabel: UILabel = {
//        let label = UILabel()
//        label.translatesAutoresizingMaskIntoConstraints = false
//        label.font = AppTheme.Fonts.caption(size: 14)
//        label.textColor = AppTheme.Colors.secondaryText
//        label.numberOfLines = 1
//        return label
//    }()
//
//    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
//        super.init(style: style, reuseIdentifier: reuseIdentifier)
//        setupViews()
//    }
//
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
//    func configure(with book: Book) {
//        coverImageView.image = UIImage(named: book.coverImageName)
//        titleLabel.text = book.title
//        authorLabel.text = book.author
//    }
//
//    private func setupViews() {
//        backgroundColor = AppTheme.Colors.background
//        selectionStyle = .none
//
//        let textStack = UIStackView(arrangedSubviews: [titleLabel, authorLabel])
//        textStack.axis = .vertical
//        textStack.spacing = 6
//        textStack.translatesAutoresizingMaskIntoConstraints = false
//
//        contentView.addSubview(coverImageView)
//        contentView.addSubview(textStack)
//
//        NSLayoutConstraint.activate([
//            coverImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: AppTheme.Layout.horizontalPadding),
//            coverImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
//            coverImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
//            coverImageView.widthAnchor.constraint(equalToConstant: 52),
//
//            textStack.leadingAnchor.constraint(equalTo: coverImageView.trailingAnchor, constant: 14),
//            textStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -AppTheme.Layout.horizontalPadding),
//            textStack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
//        ])
//    }
//}



final class CategoryBooksViewController: UIViewController{
    
    
    
    private let genre : Genre
    
     init(genre: Genre) {
        self.genre = genre
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    
    
}
