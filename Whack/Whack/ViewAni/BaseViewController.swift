//
//  BaseViewController.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

class BaseViewController: UIViewController {
    
    // Background image view
    let backdropImageView = UIImageView()
    let obscureLayer = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureBackdrop()
    }
    
    func configureBackdrop() {
        // Add background image
        backdropImageView.image = UIImage(named: "beiwww")
        backdropImageView.contentMode = .scaleAspectFill
        backdropImageView.translatesAutoresizingMaskIntoConstraints = false
        view.insertSubview(backdropImageView, at: 0)
        
        // Add obscure layer with transparency
        obscureLayer.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        obscureLayer.translatesAutoresizingMaskIntoConstraints = false
        view.insertSubview(obscureLayer, at: 1)
        
        NSLayoutConstraint.activate([
            backdropImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backdropImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdropImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdropImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            obscureLayer.topAnchor.constraint(equalTo: view.topAnchor),
            obscureLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            obscureLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            obscureLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func fabricateCustomBackButton() -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle("Back", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.backgroundColor = UIColor.systemRed.withAlphaComponent(0.8)
        button.layer.cornerRadius = 20
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 4)
        button.layer.shadowOpacity = 0.3
        button.layer.shadowRadius = 6
        button.translatesAutoresizingMaskIntoConstraints = false
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 20)
        return button
    }
    
    func fabricateStyledButton(title: String, backgroundColor: UIColor = .systemBlue) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        button.backgroundColor = backgroundColor
        button.layer.cornerRadius = 25
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 4)
        button.layer.shadowOpacity = 0.4
        button.layer.shadowRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
}

