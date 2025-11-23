//
//  TargetSelectorViewController.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

class TargetSelectorViewController: BaseViewController {
    
    let gameMode: GameplayMode
    let titleLabel = UILabel()
    let scrollView = UIScrollView()
    let contentStack = UIStackView()
    let backButton = UIButton(type: .system)
    
    init(mode: GameplayMode) {
        self.gameMode = mode
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterface()
        animateEntrance()
    }
    
    func configureInterface() {
        // Title
        titleLabel.text = gameMode == .suitSpecific ? "Select Target Suit" : "Select Target Value"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOffset = CGSize(width: 0, height: 3)
        titleLabel.layer.shadowOpacity = 0.6
        titleLabel.layer.shadowRadius = 5
        view.addSubview(titleLabel)
        
        // Scroll view
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        view.addSubview(scrollView)
        
        // Content stack
        contentStack.axis = .vertical
        contentStack.spacing = 16
        contentStack.alignment = .center
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentStack)
        
        // Back button
        backButton.setTitle("Back ", for: .normal)
        backButton.setTitleColor(.white, for: .normal)
        backButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        backButton.backgroundColor = UIColor.systemRed.withAlphaComponent(0.8)
        backButton.layer.cornerRadius = 20
        backButton.layer.shadowColor = UIColor.black.cgColor
        backButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        backButton.layer.shadowOpacity = 0.3
        backButton.layer.shadowRadius = 6
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.addTarget(self, action: #selector(backButtonTouched), for: .touchUpInside)
        view.addSubview(backButton)
        
        // Create option buttons
        if gameMode == .suitSpecific {
            createSuitOptions()
        } else {
            createValueOptions()
        }
        
        // Layout
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            scrollView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 40),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentStack.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            backButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 100),
            backButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func createSuitOptions() {
        let suits: [(MahjongSuit, String, UIColor)] = [
            (.bamboo, "🎋 Bamboo", .systemGreen),
            (.dots, "⚪️ Dots", .systemBlue),
            (.characters, "🀄️ Characters", .systemRed)
        ]
        
        for (suit, title, color) in suits {
            let button = fabricateStyledButton(title: title, backgroundColor: color.withAlphaComponent(0.85))
            button.widthAnchor.constraint(equalToConstant: 300).isActive = true
            button.heightAnchor.constraint(equalToConstant: 60).isActive = true
            button.tag = suits.firstIndex(where: { $0.0 == suit })!
            button.addTarget(self, action: #selector(suitOptionSelected(_:)), for: .touchUpInside)
            contentStack.addArrangedSubview(button)
        }
    }
    
    func createValueOptions() {
        let values = ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
        let colors: [UIColor] = [.systemPink, .systemOrange, .systemYellow, .systemGreen, 
                                  .systemTeal, .systemBlue, .systemIndigo, .systemPurple, .systemRed]
        
        for (index, value) in values.enumerated() {
            let button = fabricateStyledButton(title: "Number \(value)", 
                                               backgroundColor: colors[index].withAlphaComponent(0.85))
            button.widthAnchor.constraint(equalToConstant: 300).isActive = true
            button.heightAnchor.constraint(equalToConstant: 60).isActive = true
            button.tag = index
            button.addTarget(self, action: #selector(valueOptionSelected(_:)), for: .touchUpInside)
            contentStack.addArrangedSubview(button)
        }
    }
    
    func animateEntrance() {
        titleLabel.executeSlideDownAnimation()
        backButton.executeFadeInAnimation()
        
        for (index, subview) in contentStack.arrangedSubviews.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3 + Double(index) * 0.1) {
                subview.executePopUpAnimation()
            }
        }
    }
    
    @objc func suitOptionSelected(_ sender: UIButton) {
        sender.executeBouncyAnimation {
            let suits: [MahjongSuit] = [.bamboo, .dots, .characters]
            let selectedSuit = suits[sender.tag]
            let gameVC = WhackGameplayViewController(mode: .suitSpecific, targetSuit: selectedSuit)
            gameVC.modalPresentationStyle = .fullScreen
            self.present(gameVC, animated: true)
        }
    }
    
    @objc func valueOptionSelected(_ sender: UIButton) {
        sender.executeBouncyAnimation {
            let targetValue = "\(sender.tag + 1)"
            let gameVC = WhackGameplayViewController(mode: .valueSpecific, targetValue: targetValue)
            gameVC.modalPresentationStyle = .fullScreen
            self.present(gameVC, animated: true)
        }
    }
    
    @objc func backButtonTouched() {
        backButton.executeBouncyAnimation {
            self.dismiss(animated: true)
        }
    }
}

