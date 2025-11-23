//
//  GameRecordsViewController.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

class GameRecordsViewController: BaseViewController {
    
    let titleLabel = UILabel()
    let tableView = UITableView()
    let backButton = UIButton(type: .system)
    let clearAllButton = UIButton(type: .system)
    let emptyStateLabel = UILabel()
    
    var gameRecords: [GameRecordModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterface()
        retrieveRecords()
        animateEntrance()
    }
    
    func configureInterface() {
        // Title
        titleLabel.text = "Game Records"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 36)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOffset = CGSize(width: 0, height: 3)
        titleLabel.layer.shadowOpacity = 0.6
        titleLabel.layer.shadowRadius = 5
        view.addSubview(titleLabel)
        
        // Table view
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(GameRecordCell.self, forCellReuseIdentifier: "GameRecordCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        // Empty state label
        emptyStateLabel.text = "No game records yet.\nPlay some games to see your scores here!"
        emptyStateLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        emptyStateLabel.textColor = UIColor(white: 0.9, alpha: 0.8)
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.numberOfLines = 0
        emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyStateLabel.isHidden = true
        view.addSubview(emptyStateLabel)
        
        // Clear all button
        clearAllButton.setTitle("🗑 Clear All", for: .normal)
        clearAllButton.setTitleColor(.white, for: .normal)
        clearAllButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        clearAllButton.backgroundColor = UIColor.systemRed.withAlphaComponent(0.8)
        clearAllButton.layer.cornerRadius = 22
        clearAllButton.layer.shadowColor = UIColor.black.cgColor
        clearAllButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        clearAllButton.layer.shadowOpacity = 0.4
        clearAllButton.layer.shadowRadius = 6
        clearAllButton.translatesAutoresizingMaskIntoConstraints = false
        clearAllButton.addTarget(self, action: #selector(clearAllButtonTouched), for: .touchUpInside)
        view.addSubview(clearAllButton)
        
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
            
            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: clearAllButton.topAnchor, constant: -20),
            
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyStateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            clearAllButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            clearAllButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            clearAllButton.widthAnchor.constraint(equalToConstant: 160),
            clearAllButton.heightAnchor.constraint(equalToConstant: 44),
            
            backButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 100),
            backButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func retrieveRecords() {
        gameRecords = GameScorePersistence.shared.retrieveAllGameRecords()
        tableView.reloadData()
        updateEmptyState()
    }
    
    func updateEmptyState() {
        emptyStateLabel.isHidden = !gameRecords.isEmpty
        tableView.isHidden = gameRecords.isEmpty
        clearAllButton.isHidden = gameRecords.isEmpty
    }
    
    func animateEntrance() {
        titleLabel.executeSlideDownAnimation()
        backButton.executeFadeInAnimation()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.tableView.executeFadeInAnimation()
            self.clearAllButton.executePopUpAnimation()
            self.emptyStateLabel.executeFadeInAnimation()
        }
    }
    
    @objc func clearAllButtonTouched() {
        clearAllButton.executeBouncyAnimation()
        
        let alert = UIAlertController(
            title: "Clear All Records",
            message: "Are you sure you want to delete all game records? This action cannot be undone.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete All", style: .destructive) { [weak self] _ in
            GameScorePersistence.shared.obliterateAllRecords()
            self?.retrieveRecords()
        })
        
        present(alert, animated: true)
    }
    
    @objc func backButtonTouched() {
        backButton.executeBouncyAnimation {
            self.dismiss(animated: true)
        }
    }
}

extension GameRecordsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gameRecords.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "GameRecordCell", for: indexPath) as! GameRecordCell
        let record = gameRecords[indexPath.row]
        cell.configureWithRecord(record)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
}

class GameRecordCell: UITableViewCell {
    
    let containerView = UIView()
    let scoreLabel = UILabel()
    let modeLabel = UILabel()
    let targetLabel = UILabel()
    let dateLabel = UILabel()
    let rankIcon = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureViews() {
        backgroundColor = .clear
        selectionStyle = .none
        
        containerView.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        containerView.layer.cornerRadius = 16
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOffset = CGSize(width: 0, height: 3)
        containerView.layer.shadowOpacity = 0.3
        containerView.layer.shadowRadius = 6
        containerView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(containerView)
        
        rankIcon.font = UIFont.systemFont(ofSize: 32)
        rankIcon.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(rankIcon)
        
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 28)
        scoreLabel.textColor = .white
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(scoreLabel)
        
        modeLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        modeLabel.textColor = UIColor(white: 0.9, alpha: 1)
        modeLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(modeLabel)
        
        targetLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        targetLabel.textColor = UIColor.yellow.withAlphaComponent(0.9)
        targetLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(targetLabel)
        
        dateLabel.font = UIFont.systemFont(ofSize: 12)
        dateLabel.textColor = UIColor(white: 0.8, alpha: 1)
        dateLabel.textAlignment = .right
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(dateLabel)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            
            rankIcon.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            rankIcon.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            
            scoreLabel.leadingAnchor.constraint(equalTo: rankIcon.trailingAnchor, constant: 12),
            scoreLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            
            modeLabel.leadingAnchor.constraint(equalTo: scoreLabel.leadingAnchor),
            modeLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 4),
            
            targetLabel.leadingAnchor.constraint(equalTo: modeLabel.leadingAnchor),
            targetLabel.topAnchor.constraint(equalTo: modeLabel.bottomAnchor, constant: 2),
            
            dateLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            dateLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
        ])
    }
    
    func configureWithRecord(_ record: GameRecordModel) {
        scoreLabel.text = "\(record.achievedScore) pts"
        modeLabel.text = record.gameModeType
        targetLabel.text = "Target: \(record.targetIdentifier)"
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        dateLabel.text = formatter.string(from: record.timestamp)
        
        // Set icon based on score
        if record.achievedScore >= 100 {
            rankIcon.text = "🏆"
        } else if record.achievedScore >= 50 {
            rankIcon.text = "🥈"
        } else if record.achievedScore >= 20 {
            rankIcon.text = "🥉"
        } else {
            rankIcon.text = "⭐️"
        }
    }
}

