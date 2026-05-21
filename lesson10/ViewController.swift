//
//  ViewController.swift
//  lesson10
//
//  Created by Slivets Margarita on 14.05.26.
//

import UIKit
import SnapKit

 
class ViewController: UIViewController {

    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Swift Quiz"
        label.font = .systemFont(ofSize: 42, weight: .bold)
        label.textColor = .systemBlue
        label.textAlignment = .center
        return label
        }()
    private let startButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Начинаем???", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 24, weight: .semibold)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 12
        button.setTitleColor(.white, for: .normal)
        return button
    }()
    
    private let image: UIImageView = {
        let image = UIImageView()
        image.image = UIImage(named: "Image")
        image.contentMode = .scaleAspectFit
        return image
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "BackgroundColor")
        setupUI()
        startButton.addAction(UIAction  { [weak self] _ in self?.startTapped()}, for: .touchUpInside)
    }
    private func setupUI() {
        view.addSubview(titleLabel)
        view.addSubview(startButton)
        view.addSubview(image)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(50)
            make.leading.equalTo(view.snp.leading).offset(30)
            make.trailing.equalTo(view.snp.trailing).offset(-30) }
        image.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(80)
            make.leading.equalTo(view.snp.leading).offset(40)
            make.trailing.equalTo(view.snp.trailing).inset(40)
            make.height.equalTo(200)}
        startButton.snp.makeConstraints { make in
            make.top.equalTo(image.snp.bottom).offset(100)
            make.leading.equalTo(view.snp.leading).offset(40)
            make.trailing.equalTo(view.snp.trailing).inset(40)
            make.height.equalTo(70)}
    }
    private func startTapped() {
        let quizVC = QuizViewController()
        let navigationController = UINavigationController(rootViewController: quizVC)
        navigationController.modalPresentationStyle = .fullScreen
        present(navigationController,animated: true)
    }
}

