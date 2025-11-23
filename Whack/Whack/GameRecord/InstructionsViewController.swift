//
//  InstructionsViewController.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

class InstructionsViewController: BaseViewController {
    
    let titleLabel = UILabel()
    let scrollView = UIScrollView()
    let contentStack = UIStackView()
    let backButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterface()
        animateEntrance()
    }
    
    func configureInterface() {
        // Title
        titleLabel.text = "How to Play"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 40)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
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
        contentStack.spacing = 20
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentStack)
        
        // Add instruction sections
        addInstructionSection(
            icon: "",
            title: "Objective",
            description: "Hit the correct mahjong tiles as they pop up from the holes! Each game lasts 60 seconds."
        )
        
        addInstructionSection(
            icon: "",
            title: "Mode 1: Suit Challenge",
            description: "You'll be given a target suit (Bamboo, Dots, or Characters). Hit only tiles of that suit to score points!\n\n✅ Correct hit: +10 points\n❌ Wrong hit: -5 points"
        )
        
        addInstructionSection(
            icon: "",
            title: "Mode 2: Value Challenge",
            description: "You'll be given a target number (1-9). Hit only tiles with that number, regardless of suit!\n\n✅ Correct hit: +10 points\n❌ Wrong hit: -5 points"
        )
        
        addInstructionSection(
            icon: "",
            title: "Gameplay Tips",
            description: "• Tiles appear randomly in different holes\n• Each tile stays visible for a short time\n• Be quick and accurate!\n• Watch the timer - you have 60 seconds\n• Try to beat your high score!"
        )
        
        addInstructionSection(
            icon: "",
            title: "Scoring",
            description: "• 100+ points: Champion! 🏆\n• 50-99 points: Great job! 🥈\n• 20-49 points: Good effort! 🥉\n• Below 20: Keep practicing! ⭐️"
        )
        
        addInstructionSection(
            icon: "",
            title: "Records",
            description: "All your game results are saved! Check the Game Records section to see your history and track your improvement."
        )
        
        // Back button
        backButton.setTitle("Back ", for: .normal)
        backButton.setTitleColor(.white, for: .normal)
        backButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        backButton.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.8)
        backButton.layer.cornerRadius = 20
        backButton.layer.shadowColor = UIColor.black.cgColor
        backButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        backButton.layer.shadowOpacity = 0.3
        backButton.layer.shadowRadius = 6
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.addTarget(self, action: #selector(backButtonTouched), for: .touchUpInside)
        view.addSubview(backButton)
        
        // Layout
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            
            scrollView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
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
    
    func addInstructionSection(icon: String, title: String, description: String) {
        let sectionContainer = UIView()
        sectionContainer.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        sectionContainer.layer.cornerRadius = 20
        sectionContainer.layer.shadowColor = UIColor.black.cgColor
        sectionContainer.layer.shadowOffset = CGSize(width: 0, height: 4)
        sectionContainer.layer.shadowOpacity = 0.3
        sectionContainer.layer.shadowRadius = 8
        sectionContainer.translatesAutoresizingMaskIntoConstraints = false
        
        let iconLabel = UILabel()
        iconLabel.text = icon
        iconLabel.font = UIFont.systemFont(ofSize: 40)
        iconLabel.translatesAutoresizingMaskIntoConstraints = false
        sectionContainer.addSubview(iconLabel)
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 22)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        sectionContainer.addSubview(titleLabel)
        
        let descriptionLabel = UILabel()
        descriptionLabel.text = description
        descriptionLabel.font = UIFont.systemFont(ofSize: 16)
        descriptionLabel.textColor = UIColor(white: 0.9, alpha: 1)
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        sectionContainer.addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
            iconLabel.topAnchor.constraint(equalTo: sectionContainer.topAnchor, constant: 16),
            iconLabel.leadingAnchor.constraint(equalTo: sectionContainer.leadingAnchor, constant: 20),
            
            titleLabel.topAnchor.constraint(equalTo: sectionContainer.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: sectionContainer.trailingAnchor, constant: -20),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            descriptionLabel.leadingAnchor.constraint(equalTo: sectionContainer.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: sectionContainer.trailingAnchor, constant: -20),
            descriptionLabel.bottomAnchor.constraint(equalTo: sectionContainer.bottomAnchor, constant: -16)
        ])
        
        contentStack.addArrangedSubview(sectionContainer)
        
        NSLayoutConstraint.activate([
            sectionContainer.widthAnchor.constraint(equalTo: contentStack.widthAnchor)
        ])
    }
    
    func animateEntrance() {
        titleLabel.executeSlideDownAnimation()
        backButton.executeFadeInAnimation()
        
        for (index, subview) in contentStack.arrangedSubviews.enumerated() {
            subview.alpha = 0
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3 + Double(index) * 0.15) {
                subview.executeFadeInAnimation(duration: 0.5)
            }
        }
    }
    
    @objc func backButtonTouched() {
        backButton.executeBouncyAnimation {
            self.dismiss(animated: true)
        }
    }
}

