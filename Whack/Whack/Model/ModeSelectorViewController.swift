//
//  ModeSelectorViewController.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

enum GameplayMode {
    case suitSpecific
    case valueSpecific
}

class ModeSelectorViewController: BaseViewController {
    
    let modeOneButton = UIButton(type: .system)
    let modeTwoButton = UIButton(type: .system)
    let backButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterface()
        animateEntrance()
    }
    
    func configureInterface() {
        // Mode 1 Button - Suit specific
        modeOneButton.setTitle("Suit Challenge", for: .normal)
        modeOneButton.setTitleColor(.white, for: .normal)
        modeOneButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 22)
        modeOneButton.titleLabel?.numberOfLines = 0
        modeOneButton.titleLabel?.textAlignment = .center
        modeOneButton.backgroundColor = UIColor.systemPurple.withAlphaComponent(0.85)
        modeOneButton.layer.cornerRadius = 25
        modeOneButton.layer.shadowColor = UIColor.black.cgColor
        modeOneButton.layer.shadowOffset = CGSize(width: 0, height: 6)
        modeOneButton.layer.shadowOpacity = 0.4
        modeOneButton.layer.shadowRadius = 8
        modeOneButton.translatesAutoresizingMaskIntoConstraints = false
        modeOneButton.addTarget(self, action: #selector(modeOneSelected), for: .touchUpInside)
        view.addSubview(modeOneButton)
        
        let modeOneDescription = UILabel()
        modeOneDescription.text = "Hit tiles of a specific suit!\nCorrect: +10 points, Wrong: -5 points"
        modeOneDescription.font = UIFont.systemFont(ofSize: 14)
        modeOneDescription.textColor = UIColor(white: 1.0, alpha: 0.9)
        modeOneDescription.textAlignment = .center
        modeOneDescription.numberOfLines = 0
        modeOneDescription.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(modeOneDescription)
        
        // Mode 2 Button - Value specific
        modeTwoButton.setTitle("Value Challenge", for: .normal)
        modeTwoButton.setTitleColor(.white, for: .normal)
        modeTwoButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 22)
        modeTwoButton.titleLabel?.numberOfLines = 0
        modeTwoButton.titleLabel?.textAlignment = .center
        modeTwoButton.backgroundColor = UIColor.systemTeal.withAlphaComponent(0.85)
        modeTwoButton.layer.cornerRadius = 25
        modeTwoButton.layer.shadowColor = UIColor.black.cgColor
        modeTwoButton.layer.shadowOffset = CGSize(width: 0, height: 6)
        modeTwoButton.layer.shadowOpacity = 0.4
        modeTwoButton.layer.shadowRadius = 8
        modeTwoButton.translatesAutoresizingMaskIntoConstraints = false
        modeTwoButton.addTarget(self, action: #selector(modeTwoSelected), for: .touchUpInside)
        view.addSubview(modeTwoButton)
        
        let modeTwoDescription = UILabel()
        modeTwoDescription.text = "Hit tiles with a specific value!\nCorrect: +10 points, Wrong: -5 points"
        modeTwoDescription.font = UIFont.systemFont(ofSize: 14)
        modeTwoDescription.textColor = UIColor(white: 1.0, alpha: 0.9)
        modeTwoDescription.textAlignment = .center
        modeTwoDescription.numberOfLines = 0
        modeTwoDescription.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(modeTwoDescription)
        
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
        
        // Layout
        NSLayoutConstraint.activate([
            modeOneButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            modeOneButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -80),
            modeOneButton.widthAnchor.constraint(equalToConstant: 320),
            modeOneButton.heightAnchor.constraint(equalToConstant: 70),
            
            modeOneDescription.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            modeOneDescription.topAnchor.constraint(equalTo: modeOneButton.bottomAnchor, constant: 12),
            modeOneDescription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            modeOneDescription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            
            modeTwoButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            modeTwoButton.topAnchor.constraint(equalTo: modeOneDescription.bottomAnchor, constant: 40),
            modeTwoButton.widthAnchor.constraint(equalToConstant: 320),
            modeTwoButton.heightAnchor.constraint(equalToConstant: 70),
            
            modeTwoDescription.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            modeTwoDescription.topAnchor.constraint(equalTo: modeTwoButton.bottomAnchor, constant: 12),
            modeTwoDescription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            modeTwoDescription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            
            backButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 100),
            backButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func animateEntrance() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.backButton.executeFadeInAnimation()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.modeOneButton.executePopUpAnimation()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            self.modeTwoButton.executePopUpAnimation()
        }
    }
    
    @objc func modeOneSelected() {
        modeOneButton.executeBouncyAnimation {
            let targetSelectorVC = TargetSelectorViewController(mode: .suitSpecific)
            targetSelectorVC.modalPresentationStyle = .fullScreen
            self.present(targetSelectorVC, animated: true)
        }
    }
    
    @objc func modeTwoSelected() {
        modeTwoButton.executeBouncyAnimation {
            let targetSelectorVC = TargetSelectorViewController(mode: .valueSpecific)
            targetSelectorVC.modalPresentationStyle = .fullScreen
            self.present(targetSelectorVC, animated: true)
        }
    }
    
    @objc func backButtonTouched() {
        backButton.executeBouncyAnimation {
            self.dismiss(animated: true)
        }
    }
}

