// Global UIKit appearance so navigation and tab bars carry the Loont type and colour.
import SwiftUI
import UIKit

enum LoontAppearance {
    static func apply() {
        let nav = UINavigationBarAppearance()
        nav.configureWithTransparentBackground()
        nav.backgroundColor = UIColor(LoontColor.bgApp).withAlphaComponent(0.82)
        nav.titleTextAttributes = [
            .font: UIFont.systemFont(ofSize: 17, weight: .bold),
            .foregroundColor: UIColor(LoontColor.textStrong)
        ]
        nav.largeTitleTextAttributes = [
            .font: LoontFont.displayUIFont(34),
            .foregroundColor: UIColor(LoontColor.textStrong),
            .kern: -0.68
        ]
        let back = UIBarButtonItemAppearance(style: .plain)
        back.normal.titleTextAttributes = [.font: UIFont.systemFont(ofSize: 17, weight: .semibold)]
        nav.buttonAppearance = back
        nav.backButtonAppearance = back
        UINavigationBar.appearance().standardAppearance = nav
        UINavigationBar.appearance().scrollEdgeAppearance = nav
        UINavigationBar.appearance().compactAppearance = nav
        UINavigationBar.appearance().tintColor = UIColor(LoontColor.textLink)

        let tab = UITabBarAppearance()
        tab.configureWithDefaultBackground()
        tab.backgroundColor = UIColor(LoontColor.bgApp).withAlphaComponent(0.82)
        let item = UITabBarItemAppearance()
        item.normal.iconColor = UIColor(LoontColor.textFaint)
        item.normal.titleTextAttributes = [.foregroundColor: UIColor(LoontColor.textFaint), .font: UIFont.systemFont(ofSize: 12, weight: .semibold)]
        item.selected.iconColor = UIColor(LoontColor.brand)
        item.selected.titleTextAttributes = [.foregroundColor: UIColor(LoontColor.brand), .font: UIFont.systemFont(ofSize: 12, weight: .bold)]
        tab.stackedLayoutAppearance = item
        tab.inlineLayoutAppearance = item
        tab.compactInlineLayoutAppearance = item
        UITabBar.appearance().standardAppearance = tab
        UITabBar.appearance().scrollEdgeAppearance = tab
        UITabBar.appearance().tintColor = UIColor(LoontColor.brand)
    }
}
