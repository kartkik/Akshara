//
//  AKTabBarController.swift
//  Akshara
//
//  Custom tab bar controller with dark rounded tab bar matching the reference design.
//  Uses SF Symbols for tab icons.
//

import UIKit

// MARK: - AKTabBarController

final class AKTabBarController: UITabBarController {

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
        setupViewControllers()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        customizeTabBarShape()
    }

    // MARK: - Setup

    private func setupTabBar() {
        // Tab bar appearance
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = AppTheme.Colors.tabBar

        // Normal state
        appearance.stackedLayoutAppearance.normal.iconColor = AppTheme.Colors.tabBarInactive
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
            .foregroundColor: AppTheme.Colors.tabBarInactive,
        ]

        // Selected state
        appearance.stackedLayoutAppearance.selected.iconColor = AppTheme.Colors.tabBarInactive
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
            .foregroundColor: AppTheme.Colors.tabBarActive,
        ]

        // Remove separator line
        appearance.shadowColor = .clear
        appearance.shadowImage = UIImage()

        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance

        // Ensure tab bar is not translucent for solid dark look
        tabBar.isTranslucent = false
    }

    private func customizeTabBarShape() {
        let cornerRadius = AppTheme.Layout.tabBarCornerRadius
        let maskPath = UIBezierPath(
            roundedRect: tabBar.bounds,
            byRoundingCorners: [.topLeft, .topRight],
            cornerRadii: CGSize(width: cornerRadius, height: cornerRadius)
        )
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = maskPath.cgPath
        tabBar.layer.mask = shapeLayer

        // Add subtle shadow above the tab bar
        tabBar.layer.shadowColor = UIColor.black.cgColor
        tabBar.layer.shadowOffset = CGSize(width: 0, height: -4)
        tabBar.layer.shadowRadius = 12
        tabBar.layer.shadowOpacity = 0.1
    }

    private func setupViewControllers() {
        let dashboardVC = DashboardViewController()
        let dashboardNavigationController = UINavigationController(rootViewController: dashboardVC)
        dashboardNavigationController.tabBarItem = UITabBarItem(
            title: nil,
            image: UIImage(systemName: "square.grid.2x2"),
            selectedImage: UIImage(systemName: "square.grid.2x2.fill")
        )

        let searchVC = createPlaceholderVC(title: "Search")
        searchVC.tabBarItem = UITabBarItem(
            title: nil,
            image: UIImage(systemName: "magnifyingglass"),
            selectedImage: UIImage(systemName: "magnifyingglass")
        )

        let bookmarksVC = createPlaceholderVC(title: "Bookmarks")
        bookmarksVC.tabBarItem = UITabBarItem(
            title: nil,
            image: UIImage(systemName: "bookmark"),
            selectedImage: UIImage(systemName: "bookmark.fill")
        )

        let profileVC = createPlaceholderVC(title: "Profile")
        profileVC.tabBarItem = UITabBarItem(
            title: nil,
            image: UIImage(systemName: "person"),
            selectedImage: UIImage(systemName: "person.fill")
        )

        viewControllers = [dashboardNavigationController, searchVC, bookmarksVC, profileVC]

        // Center the tab bar icons vertically (no title)
        viewControllers?.forEach { vc in
            vc.tabBarItem.imageInsets = UIEdgeInsets(top: 6, left: 0, bottom: -6, right: 0)
        }
    }

    // MARK: - Helpers

    private func createPlaceholderVC(title: String) -> UIViewController {
        let vc = UIViewController()
        vc.view.backgroundColor = AppTheme.Colors.background
        let label = UILabel()
        label.text = title
        label.font = AppTheme.Fonts.heading()
        label.textColor = AppTheme.Colors.primaryText
        label.translatesAutoresizingMaskIntoConstraints = false
        vc.view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: vc.view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: vc.view.centerYAnchor),
        ])
        return vc
    }
}
