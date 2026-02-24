//
//  NavigationController.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.03.2025.
//

import UIKit

@MainActor
public final class NavigationController: UINavigationController {

    convenience init(
        isNavigationBarHidden: Bool = true,
        delegate: NavigationControllerTransitionDelegate? = nil
    ) {
        self.init(nibName: nil, bundle: nil)
        self.isNavigationBarHidden = isNavigationBarHidden
        self.delegate = delegate
    }

    private override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
