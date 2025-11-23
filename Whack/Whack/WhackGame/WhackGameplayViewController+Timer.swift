//
//  WhackGameplayViewController+Timer.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

extension WhackGameplayViewController {
    
    func configureGameTimers() {
        setupCountdownTimer()
        setupTileSpawnTimer()
    }
    
    func setupCountdownTimer() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.updateRemainingTime()
        }
    }
    
    func setupTileSpawnTimer() {
        spawnTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: true) { [weak self] _ in
            self?.spawnRandomTile()
        }
    }
    
    func updateRemainingTime() {
        remainingTime -= 1
        timerLabel.text = "⏱ \(remainingTime)s"
        
        if remainingTime <= 10 {
            timerLabel.textColor = .systemRed
            timerLabel.executeBouncyAnimation()
        }
        
        if remainingTime <= 0 {
            terminateGameplay()
        }
    }
    
    func invalidateAllTimers() {
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
        gameTimer = nil
        spawnTimer = nil
    }
    
    func pauseGameTimers() {
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
    }
    
    func resumeGameTimers() {
        commenceTimerCountdown()
        activateSpawningMechanism()
    }
}

