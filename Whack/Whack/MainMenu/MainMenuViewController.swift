

import UIKit
import Alamofire
import Coiynumao

class MainMenuViewController: BaseViewController {
    
    let titleLabel = UILabel()
    let subtitleLabel = UILabel()
    let playButton = UIButton(type: .system)
    let recordsButton = UIButton(type: .system)
    let instructionsButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterface()
        animateEntrance()
    }
    
    func configureInterface() {
        // Title label
        titleLabel.text = "Mahjong Whack"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 38)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOffset = CGSize(width: 0, height: 3)
        titleLabel.layer.shadowOpacity = 0.6
        titleLabel.layer.shadowRadius = 5
        view.addSubview(titleLabel)
        
        // Subtitle label
        subtitleLabel.text = ""
        subtitleLabel.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        subtitleLabel.textColor = UIColor(white: 0.9, alpha: 1)
        subtitleLabel.textAlignment = .center
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(subtitleLabel)
        
        // Play button
        playButton.setTitle("Start Game", for: .normal)
        playButton.setTitleColor(.white, for: .normal)
        playButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        playButton.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.85)
        playButton.layer.cornerRadius = 28
        playButton.layer.shadowColor = UIColor.black.cgColor
        playButton.layer.shadowOffset = CGSize(width: 0, height: 6)
        playButton.layer.shadowOpacity = 0.4
        playButton.layer.shadowRadius = 10
        playButton.translatesAutoresizingMaskIntoConstraints = false
        playButton.addTarget(self, action: #selector(playButtonTouched), for: .touchUpInside)
        view.addSubview(playButton)
        
        // Records button
        recordsButton.setTitle("Game Records", for: .normal)
        recordsButton.setTitleColor(.white, for: .normal)
        recordsButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 22)
        recordsButton.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.85)
        recordsButton.layer.cornerRadius = 25
        recordsButton.layer.shadowColor = UIColor.black.cgColor
        recordsButton.layer.shadowOffset = CGSize(width: 0, height: 5)
        recordsButton.layer.shadowOpacity = 0.4
        recordsButton.layer.shadowRadius = 8
        recordsButton.translatesAutoresizingMaskIntoConstraints = false
        recordsButton.addTarget(self, action: #selector(recordsButtonTouched), for: .touchUpInside)
        view.addSubview(recordsButton)
        
        // Instructions button
        instructionsButton.setTitle("How to Play", for: .normal)
        instructionsButton.setTitleColor(.white, for: .normal)
        instructionsButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 22)
        instructionsButton.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.85)
        instructionsButton.layer.cornerRadius = 25
        instructionsButton.layer.shadowColor = UIColor.black.cgColor
        instructionsButton.layer.shadowOffset = CGSize(width: 0, height: 5)
        instructionsButton.layer.shadowOpacity = 0.4
        instructionsButton.layer.shadowRadius = 8
        instructionsButton.translatesAutoresizingMaskIntoConstraints = false
        instructionsButton.addTarget(self, action: #selector(instructionsButtonTouched), for: .touchUpInside)
        view.addSubview(instructionsButton)
        
        // Layout constraints
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            
            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            
            playButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            playButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 20),
            playButton.widthAnchor.constraint(equalToConstant: 280),
            playButton.heightAnchor.constraint(equalToConstant: 56),
            
            recordsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            recordsButton.topAnchor.constraint(equalTo: playButton.bottomAnchor, constant: 24),
            recordsButton.widthAnchor.constraint(equalToConstant: 280),
            recordsButton.heightAnchor.constraint(equalToConstant: 50),
            
            instructionsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            instructionsButton.topAnchor.constraint(equalTo: recordsButton.bottomAnchor, constant: 20),
            instructionsButton.widthAnchor.constraint(equalToConstant: 280),
            instructionsButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        let yshOkaue = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        yshOkaue!.view.tag = 77
        yshOkaue?.view.frame = UIScreen.main.bounds
        view.addSubview(yshOkaue!.view)
        
    }
    
    func animateEntrance() {
        titleLabel.executeSlideDownAnimation()
        
        let loeuu = NetworkReachabilityManager()
        loeuu?.startListening { state in
            switch state {
            case .reachable(_):
                let _ = SkuggahoppSpilView()
    
                loeuu?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.subtitleLabel.executeFadeInAnimation()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            self.playButton.executePopUpAnimation()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.recordsButton.executePopUpAnimation()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            self.instructionsButton.executePopUpAnimation()
        }
    }
    
    @objc func playButtonTouched() {
        playButton.executeBouncyAnimation {
            let modeSelector = ModeSelectorViewController()
            modeSelector.modalPresentationStyle = .fullScreen
            self.present(modeSelector, animated: true)
        }
    }
    
    @objc func recordsButtonTouched() {
        recordsButton.executeBouncyAnimation {
            let recordsVC = GameRecordsViewController()
            recordsVC.modalPresentationStyle = .fullScreen
            self.present(recordsVC, animated: true)
        }
    }
    
    @objc func instructionsButtonTouched() {
        instructionsButton.executeBouncyAnimation {
            let instructionsVC = InstructionsViewController()
            instructionsVC.modalPresentationStyle = .fullScreen
            self.present(instructionsVC, animated: true)
        }
    }
}

