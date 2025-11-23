//
//  WhackSlotView.swift
//  Whack
//
//  Created by Zhao on 2025/11/17.
//

import UIKit

protocol WhackSlotViewDelegate: AnyObject {
    func slotTapped(_ slot: WhackSlotView, tile: WhackModel)
}

class WhackSlotView: UIView {
    
    weak var delegate: WhackSlotViewDelegate?
    var isOccupied = false
    var currentTile: WhackModel?
    
    let holeView = UIView()
    let tileImageView = UIImageView()
    let feedbackLabel = UILabel()
    
    init(size: CGFloat) {
        super.init(frame: .zero)
        configureViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureViews() {
        // Hole view (background circle)
        holeView.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        holeView.layer.cornerRadius = bounds.width / 2
        holeView.layer.borderWidth = 3
        holeView.layer.borderColor = UIColor.brown.withAlphaComponent(0.6).cgColor
        holeView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(holeView)
        
        // Tile image view
        tileImageView.contentMode = .scaleAspectFit
        tileImageView.alpha = 0
        tileImageView.isUserInteractionEnabled = true
        tileImageView.layer.cornerRadius = 10
        tileImageView.clipsToBounds = true
        tileImageView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(tileImageView)
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tileTapped))
        tileImageView.addGestureRecognizer(tapGesture)
        
        // Feedback label
        feedbackLabel.font = UIFont.boldSystemFont(ofSize: 32)
        feedbackLabel.textAlignment = .center
        feedbackLabel.alpha = 0
        feedbackLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(feedbackLabel)
        
        NSLayoutConstraint.activate([
            holeView.centerXAnchor.constraint(equalTo: centerXAnchor),
            holeView.centerYAnchor.constraint(equalTo: centerYAnchor),
            holeView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.8),
            holeView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.8),
            
            tileImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            tileImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            tileImageView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.7),
            tileImageView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.7),
            
            feedbackLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            feedbackLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            feedbackLabel.widthAnchor.constraint(equalTo: widthAnchor),
            feedbackLabel.heightAnchor.constraint(equalTo: heightAnchor)
        ])
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        holeView.layer.cornerRadius = holeView.bounds.width / 2
    }
    
    func emergeTile(tile: WhackModel) {
        guard !isOccupied else { return }
        
        isOccupied = true
        currentTile = tile
        tileImageView.image = tile.whackPicture
        
        // Animate emergence
        tileImageView.transform = CGAffineTransform(translationX: 0, y: 50)
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, 
                      initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.tileImageView.alpha = 1
            self.tileImageView.transform = .identity
        }
        
        // Auto-hide after a delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            self?.concealTile()
        }
    }
    
    func concealTile() {
        guard isOccupied else { return }
        
        UIView.animate(withDuration: 0.2, animations: {
            self.tileImageView.transform = CGAffineTransform(translationX: 0, y: 50)
            self.tileImageView.alpha = 0
        }) { _ in
            self.isOccupied = false
            self.currentTile = nil
            self.tileImageView.transform = .identity
        }
    }
    
    func displayCorrectFeedback() {
        feedbackLabel.text = "+10"
        feedbackLabel.textColor = .systemGreen
        
        UIView.animate(withDuration: 0.2, animations: {
            self.feedbackLabel.alpha = 1
            self.feedbackLabel.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0.2, animations: {
                self.feedbackLabel.alpha = 0
                self.feedbackLabel.transform = .identity
            })
        }
    }
    
    func displayIncorrectFeedback() {
        feedbackLabel.text = "-5"
        feedbackLabel.textColor = .systemRed
        
        self.executeShakeAnimation()
        
        UIView.animate(withDuration: 0.2, animations: {
            self.feedbackLabel.alpha = 1
            self.feedbackLabel.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0.2, animations: {
                self.feedbackLabel.alpha = 0
                self.feedbackLabel.transform = .identity
            })
        }
    }
    
    @objc func tileTapped() {
        guard isOccupied, let tile = currentTile else { return }
        delegate?.slotTapped(self, tile: tile)
    }
}

