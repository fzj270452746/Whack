//
//  WhackGameplayViewController.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

class WhackGameplayViewController: BaseViewController {
    
    let gameMode: GameplayMode
    let targetSuit: MahjongSuit?
    let targetValue: String?
    
    var currentScore = 0
    var remainingTime = 60
    var gameTimer: Timer?
    var whackSlots: [WhackSlotView] = []
    var spawnTimer: Timer?
    
    let scoreLabel = UILabel()
    let timerLabel = UILabel()
    let targetInfoLabel = UILabel()
    let pauseButton = UIButton(type: .system)
    let backButton = UIButton(type: .system)
    let gridContainer = UIView()
    
    init(mode: GameplayMode, targetSuit: MahjongSuit? = nil, targetValue: String? = nil) {
        self.gameMode = mode
        self.targetSuit = targetSuit
        self.targetValue = targetValue
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterface()
        initiateGameplay()
    }
    
    func configureInterface() {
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
        
        // Score label
        scoreLabel.text = "Score: 0"
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 24)
        scoreLabel.textColor = .white
        scoreLabel.textAlignment = .center
        scoreLabel.layer.shadowColor = UIColor.black.cgColor
        scoreLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        scoreLabel.layer.shadowOpacity = 0.6
        scoreLabel.layer.shadowRadius = 4
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scoreLabel)
        
        // Timer label
        timerLabel.text = "⏱ 60s"
        timerLabel.font = UIFont.boldSystemFont(ofSize: 28)
        timerLabel.textColor = .white
        timerLabel.textAlignment = .center
        timerLabel.layer.shadowColor = UIColor.black.cgColor
        timerLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        timerLabel.layer.shadowOpacity = 0.6
        timerLabel.layer.shadowRadius = 4
        timerLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(timerLabel)
        
        // Target info label
        var targetText = ""
        if gameMode == .suitSpecific, let suit = targetSuit {
            targetText = "Target: Hit \(suit.rawValue)!"
        } else if gameMode == .valueSpecific, let value = targetValue {
            targetText = "Target: Hit Number \(value)!"
        }
        targetInfoLabel.text = targetText
        targetInfoLabel.font = UIFont.boldSystemFont(ofSize: 22)
        targetInfoLabel.textColor = UIColor.yellow
        targetInfoLabel.textAlignment = .center
        targetInfoLabel.numberOfLines = 0
        targetInfoLabel.layer.shadowColor = UIColor.black.cgColor
        targetInfoLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        targetInfoLabel.layer.shadowOpacity = 0.8
        targetInfoLabel.layer.shadowRadius = 4
        targetInfoLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(targetInfoLabel)
        
        // Pause button
        pauseButton.setTitle("⏸ Pause", for: .normal)
        pauseButton.setTitleColor(.white, for: .normal)
        pauseButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        pauseButton.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.8)
        pauseButton.layer.cornerRadius = 18
        pauseButton.layer.shadowColor = UIColor.black.cgColor
        pauseButton.layer.shadowOffset = CGSize(width: 0, height: 3)
        pauseButton.layer.shadowOpacity = 0.4
        pauseButton.layer.shadowRadius = 5
        pauseButton.translatesAutoresizingMaskIntoConstraints = false
        pauseButton.addTarget(self, action: #selector(pauseButtonTouched), for: .touchUpInside)
        view.addSubview(pauseButton)
        
        // Grid container
        gridContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(gridContainer)
        
        // Create whack slots
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let columns = isIPad ? 4 : 3
        let rows = isIPad ? 4 : 4
        
        createWhackSlotGrid(rows: rows, columns: columns)
        
        // Layout
        NSLayoutConstraint.activate([
            backButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 100),
            backButton.heightAnchor.constraint(equalToConstant: 40),
            
            scoreLabel.leadingAnchor.constraint(equalTo: backButton.trailingAnchor, constant: 12),
            scoreLabel.centerYAnchor.constraint(equalTo: backButton.centerYAnchor),
            
            timerLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            timerLabel.centerYAnchor.constraint(equalTo: backButton.centerYAnchor),
            
            targetInfoLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            targetInfoLabel.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: 16),
            targetInfoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            targetInfoLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            pauseButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pauseButton.topAnchor.constraint(equalTo: targetInfoLabel.bottomAnchor, constant: 12),
            pauseButton.widthAnchor.constraint(equalToConstant: 100),
            pauseButton.heightAnchor.constraint(equalToConstant: 36),
            
            gridContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            gridContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 45),
            gridContainer.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, constant: -40),
            gridContainer.heightAnchor.constraint(lessThanOrEqualTo: view.heightAnchor, multiplier: 0.6)
        ])
    }
    
    func createWhackSlotGrid(rows: Int, columns: Int) {
        let slotSize: CGFloat = UIDevice.current.userInterfaceIdiom == .pad ? 140 : 90
        let spacing: CGFloat = UIDevice.current.userInterfaceIdiom == .pad ? 20 : 12
        
        for row in 0..<rows {
            for col in 0..<columns {
                let slot = WhackSlotView(size: slotSize)
                slot.translatesAutoresizingMaskIntoConstraints = false
                slot.delegate = self
                gridContainer.addSubview(slot)
                whackSlots.append(slot)
                
                NSLayoutConstraint.activate([
                    slot.widthAnchor.constraint(equalToConstant: slotSize),
                    slot.heightAnchor.constraint(equalToConstant: slotSize),
                    slot.leadingAnchor.constraint(equalTo: gridContainer.leadingAnchor, 
                                                   constant: CGFloat(col) * (slotSize + spacing)),
                    slot.topAnchor.constraint(equalTo: gridContainer.topAnchor, 
                                               constant: CGFloat(row) * (slotSize + spacing))
                ])
            }
        }
        
        let totalWidth = CGFloat(columns) * slotSize + CGFloat(columns - 1) * spacing
        let totalHeight = CGFloat(rows) * slotSize + CGFloat(rows - 1) * spacing
        
        NSLayoutConstraint.activate([
            gridContainer.widthAnchor.constraint(equalToConstant: totalWidth),
            gridContainer.heightAnchor.constraint(equalToConstant: totalHeight)
        ])
    }
    
    func initiateGameplay() {
        // Animate entrance
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.commenceTimerCountdown()
            self.activateSpawningMechanism()
        }
    }
    
    func commenceTimerCountdown() {
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.remainingTime -= 1
            self.timerLabel.text = "⏱ \(self.remainingTime)s"
            
            if self.remainingTime <= 10 {
                self.timerLabel.textColor = .systemRed
                self.timerLabel.executeBouncyAnimation()
            }
            
            if self.remainingTime <= 0 {
                self.terminateGameplay()
            }
        }
    }
    
    func activateSpawningMechanism() {
        spawnTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: true) { [weak self] _ in
            self?.spawnRandomTile()
        }
    }
    
    func spawnRandomTile() {
        let availableSlots = whackSlots.filter { !$0.isOccupied }
        guard !availableSlots.isEmpty else { return }
        
        let randomSlot = availableSlots.randomElement()!
        
        // Determine which tile to spawn
        var tileToSpawn: WhackModel?
        
        // In Value Challenge mode, increase target tile frequency
        if gameMode == .valueSpecific, let targetVal = targetValue {
            let shouldSpawnTarget = Int.random(in: 1...100) <= 60 // 60% chance for target tile
            
            if shouldSpawnTarget {
                let targetTiles = MahjongRepository.shared.retrieveTilesByValue(targetVal)
                tileToSpawn = targetTiles.randomElement()
            }
        } 
        // In Suit Challenge mode, increase target tile frequency
        else if gameMode == .suitSpecific, let targetSt = targetSuit {
            let shouldSpawnTarget = Int.random(in: 1...100) <= 50 // 50% chance for target tile
            
            if shouldSpawnTarget {
                let targetTiles = MahjongRepository.shared.retrieveTilesBySuit(targetSt)
                tileToSpawn = targetTiles.randomElement()
            }
        }
        
        // If no target tile chosen, spawn random tile
        if tileToSpawn == nil {
            tileToSpawn = MahjongRepository.shared.obtainRandomTile()
        }
        
        if let tile = tileToSpawn {
            randomSlot.emergeTile(tile: tile)
        }
    }
    
    func terminateGameplay() {
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
        
        // Hide all tiles
        whackSlots.forEach { $0.concealTile() }
        
        // Save score
        let targetIdentifier = gameMode == .suitSpecific ? 
            (targetSuit?.rawValue ?? "") : (targetValue ?? "")
        let modeString = gameMode == .suitSpecific ? "Suit Mode" : "Value Mode"
        
        GameScorePersistence.shared.preserveGameRecord(
            score: currentScore,
            mode: modeString,
            target: targetIdentifier
        )
        
        // Show results
        displayResultsDialog()
    }
    
    func displayResultsDialog() {
        let alert = UIAlertController(
            title: "Game Over!",
            message: "Your Score: \(currentScore)\n\nWould you like to play again?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Play Again", style: .default) { [weak self] _ in
            self?.restartGameplay()
        })
        
        alert.addAction(UIAlertAction(title: "Main Menu", style: .cancel) { [weak self] _ in
            self?.returnToMainMenu()
        })
        
        present(alert, animated: true)
    }
    
    func restartGameplay() {
        currentScore = 0
        remainingTime = 60
        scoreLabel.text = "Score: 0"
        timerLabel.text = "⏱ 60s"
        timerLabel.textColor = .white
        initiateGameplay()
    }
    
    func returnToMainMenu() {
        dismiss(animated: true) {
            if let presentingVC = self.presentingViewController?.presentingViewController?.presentingViewController {
                presentingVC.dismiss(animated: true)
            }
        }
    }
    
    @objc func pauseButtonTouched() {
        pauseButton.executeBouncyAnimation()
        
        let isPaused = gameTimer?.isValid == false
        
        if isPaused {
            // Resume
            pauseButton.setTitle("⏸ Pause", for: .normal)
            commenceTimerCountdown()
            activateSpawningMechanism()
        } else {
            // Pause
            pauseButton.setTitle("▶️ Resume", for: .normal)
            gameTimer?.invalidate()
            spawnTimer?.invalidate()
        }
    }
    
    @objc func backButtonTouched() {
        backButton.executeBouncyAnimation()
        
        // Pause the game
        if gameTimer?.isValid == true {
            gameTimer?.invalidate()
            spawnTimer?.invalidate()
        }
        
        let alert = UIAlertController(
            title: "Leave Game?",
            message: "Are you sure you want to leave? Your current progress will be lost.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel) { [weak self] _ in
            // Resume the game if it wasn't already paused
            if self?.pauseButton.titleLabel?.text?.contains("Resume") == false {
                self?.commenceTimerCountdown()
                self?.activateSpawningMechanism()
            }
        })
        
        alert.addAction(UIAlertAction(title: "Leave", style: .destructive) { [weak self] _ in
            self?.dismiss(animated: true)
        })
        
        present(alert, animated: true)
    }
}

extension WhackGameplayViewController: WhackSlotViewDelegate {
    func slotTapped(_ slot: WhackSlotView, tile: WhackModel) {
        var isCorrectHit = false
        
        if gameMode == .suitSpecific {
            isCorrectHit = tile.whackLei == targetSuit?.rawValue
        } else {
            isCorrectHit = tile.whackTitleValue == targetValue
        }
        
        if isCorrectHit {
            currentScore += 10
            slot.displayCorrectFeedback()
        } else {
            currentScore -= 5
            slot.displayIncorrectFeedback()
        }
        
        scoreLabel.text = "Score: \(currentScore)"
        scoreLabel.executeBouncyAnimation()
        
        slot.concealTile()
    }
}

