//
//  GameScorePersistence.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import Foundation
import CoreData
import UIKit

struct GameRecordModel {
    let timestamp: Date
    let achievedScore: Int
    let gameModeType: String
    let targetIdentifier: String
}

class GameScorePersistence {
    static let shared = GameScorePersistence()
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "Whack")
        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Unable to load persistent stores: \(error)")
            }
        }
        return container
    }()
    
    var contextualize: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    func preserveGameRecord(score: Int, mode: String, target: String) {
        let context = contextualize
        let entity = NSEntityDescription.entity(forEntityName: "GameScoreEntity", in: context)!
        let record = NSManagedObject(entity: entity, insertInto: context)
        
        record.setValue(Date(), forKey: "timestamp")
        record.setValue(score, forKey: "achievedScore")
        record.setValue(mode, forKey: "gameModeType")
        record.setValue(target, forKey: "targetIdentifier")
        
        do {
            try context.save()
        } catch {
            print("Failed to save game record: \(error)")
        }
    }
    
    func retrieveAllGameRecords() -> [GameRecordModel] {
        let context = contextualize
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "GameScoreEntity")
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: "timestamp", ascending: false)]
        
        do {
            let results = try context.fetch(fetchRequest)
            return results.compactMap { object in
                guard let timestamp = object.value(forKey: "timestamp") as? Date,
                      let score = object.value(forKey: "achievedScore") as? Int,
                      let mode = object.value(forKey: "gameModeType") as? String,
                      let target = object.value(forKey: "targetIdentifier") as? String else {
                    return nil
                }
                return GameRecordModel(timestamp: timestamp, achievedScore: score, gameModeType: mode, targetIdentifier: target)
            }
        } catch {
            print("Failed to fetch records: \(error)")
            return []
        }
    }
    
    func obliterateAllRecords() {
        let context = contextualize
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "GameScoreEntity")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
            try context.save()
        } catch {
            print("Failed to delete all records: \(error)")
        }
    }
}

