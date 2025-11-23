//
//  MainMenuViewController+Actions.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

extension MainMenuViewController {
    
    func setupButtonTargets() {
        playButton.addTarget(self, action: #selector(playButtonTouched), for: .touchUpInside)
        recordsButton.addTarget(self, action: #selector(recordsButtonTouched), for: .touchUpInside)
        instructionsButton.addTarget(self, action: #selector(instructionsButtonTouched), for: .touchUpInside)
    }
    
    func presentModeSelector() {
        let modeSelector = ModeSelectorViewController()
        modeSelector.modalPresentationStyle = .fullScreen
        present(modeSelector, animated: true)
    }
    
    func presentRecordsViewController() {
        let recordsVC = GameRecordsViewController()
        recordsVC.modalPresentationStyle = .fullScreen
        present(recordsVC, animated: true)
    }
    
    func presentInstructionsViewController() {
        let instructionsVC = InstructionsViewController()
        instructionsVC.modalPresentationStyle = .fullScreen
        present(instructionsVC, animated: true)
    }
}

