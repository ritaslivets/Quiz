//
//  resultViewController.swift
//  lesson10
//
//  Created by Slivets Margarita on 21.05.26.
//
import UIKit
import SnapKit
class resultViewController: UIViewController {
    private let correctAnswersCount: Int
    private let totalQuestionsCount: Int
    private let backButton: UIButton = {
        let backButton = UIButton(type: .system )
        backButton.backgroundColor = .systemBlue
        backButton.setTitleColor(.white, for: .normal)
        backButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        backButton.layer.cornerRadius = 12
        backButton.setTitle("Пройти еще раз", for: .normal)
        return backButton
    }()
    private lazy var textLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        label.textColor = .systemBlue
        label.textAlignment = .center
        label.text = """
        Вы ответили правильно на \(correctAnswersCount) из \(totalQuestionsCount) вопросов.
        
        \(correctAnswersCount == totalQuestionsCount ? "Поздравляем вы супер-умница!" : "Попробуй еще раз!")
        """
        return label
    }()
    
    init(correctAnswersCount: Int, totalQuestionsCount: Int) {
        self.correctAnswersCount = correctAnswersCount
        self.totalQuestionsCount = totalQuestionsCount
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private let resLabel: UILabel = {
        let resultLabel = UILabel()
        resultLabel.text = "Результат :"
        resultLabel.textAlignment = .center
        resultLabel.textColor = .systemBlue
        resultLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        return resultLabel
    }()
//
override func viewDidLoad() {
    super.viewDidLoad()
    setupUI()
}
    
    private func setupUI() {
        view.backgroundColor = UIColor(named: "BackgroundColor")
        view.addSubview(resLabel)
        resLabel.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview().inset(30)
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(40)
        }
        view.addSubview(textLabel)
        textLabel.snp.makeConstraints {
            $0.top.equalTo(resLabel.snp.bottom).offset(70)
            $0.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
        view.addSubview(backButton)
        backButton.snp.makeConstraints {
            $0.top.equalTo(textLabel.snp.bottom).offset(40)
            $0.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
        backButton.addAction(UIAction { [weak self] _ in
            self?.returnBack()
        }, for: .touchUpInside)
    }
    private func returnBack() {
        let retVC = ViewController()
        let navigationController = UINavigationController(rootViewController: retVC)
        navigationController.modalPresentationStyle = .fullScreen
        present(navigationController,animated: true)
    }
        
}
