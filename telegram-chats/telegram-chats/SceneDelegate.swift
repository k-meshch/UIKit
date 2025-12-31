//
//  SceneDelegate.swift
//  telegram-chats
//
//  Created by Ksenia Meshcheryakova on 21.11.2025.
//
import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    private var appCoordinator: AppCoordinator?

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)

        let navigationController = UINavigationController()

        window.rootViewController = navigationController

        let coordinator = AppCoordinator(navigationController: navigationController)
        self.appCoordinator = coordinator
        coordinator.start()

        window.makeKeyAndVisible()
        self.window = window
    }
}
