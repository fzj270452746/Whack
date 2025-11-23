//
//  GameRecordsViewController+TableView.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

extension GameRecordsViewController {
    
    func configureTableView() {
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(GameRecordCell.self, forCellReuseIdentifier: "GameRecordCell")
    }
    
    func reloadTableData() {
        tableView.reloadData()
        updateEmptyState()
    }
    
    func displayClearConfirmation() {
        let alert = UIAlertController(
            title: "Clear All Records",
            message: "Are you sure you want to delete all game records? This action cannot be undone.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete All", style: .destructive) { [weak self] _ in
            self?.performClearAllRecords()
        })
        
        present(alert, animated: true)
    }
    
    func performClearAllRecords() {
        GameScorePersistence.shared.obliterateAllRecords()
        retrieveRecords()
    }
}

