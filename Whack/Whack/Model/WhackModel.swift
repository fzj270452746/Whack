//
//  WhackModel.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import Foundation
import UIKit

struct WhackModel {
    var whackPicture: UIImage?
    var whackTitleValue: String // Face value
    var whackLei: String // Suit type
}

// Mahjong Suit Types
enum MahjongSuit: String, CaseIterable {
    case bamboo = "Bamboo"
    case dots = "Dots"
    case characters = "Characters"
}

// All mahjong tiles data
class MahjongRepository {
    static let shared = MahjongRepository()
    
    var allTiles: [WhackModel] = []
    
    init() {
        initializeTiles()
    }
    
    func initializeTiles() {
        // Bamboo tiles (wha)
        for i in 1...9 {
            let tile = WhackModel(
                whackPicture: UIImage(named: "wha \(i)"),
                whackTitleValue: "\(i)",
                whackLei: MahjongSuit.bamboo.rawValue
            )
            allTiles.append(tile)
        }
        
        // Dots tiles (whb)
        for i in 1...9 {
            let tile = WhackModel(
                whackPicture: UIImage(named: "whb \(i)"),
                whackTitleValue: "\(i)",
                whackLei: MahjongSuit.dots.rawValue
            )
            allTiles.append(tile)
        }
        
        // Characters tiles (whc)
        for i in 1...9 {
            let tile = WhackModel(
                whackPicture: UIImage(named: "whc \(i)"),
                whackTitleValue: "\(i)",
                whackLei: MahjongSuit.characters.rawValue
            )
            allTiles.append(tile)
        }
    }
    
    func retrieveTilesBySuit(_ suit: MahjongSuit) -> [WhackModel] {
        return allTiles.filter { $0.whackLei == suit.rawValue }
    }
    
    func retrieveTilesByValue(_ value: String) -> [WhackModel] {
        return allTiles.filter { $0.whackTitleValue == value }
    }
    
    func obtainRandomTile() -> WhackModel? {
        return allTiles.randomElement()
    }
}
