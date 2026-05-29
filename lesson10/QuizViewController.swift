//
//  SecondViewController.swift
//  lesson10
//
//  Created by Slivets Margarita on 14.05.26.
//

import UIKit
import SnapKit
class QuizViewController: UIViewController {
    struct Question {
        let text: String
        let additionalText: String?
        let answers: [String]
        let correctAnswear: Int
    }

    struct Information {
        let allQuestions: [Question] = [
            Question(text: "Что будет выведено в консоль?\nvar x = 5\nlet y = x\nx = 10\nprint(y)", additionalText: nil, answers: ["10", "5", "Ошибка компиляции", "nil"], correctAnswear: 1), Question(text: "Как правильно объявить опциональную строку?", additionalText: "Опциональный тип может содержать nil или значение ", answers: ["var name: String", "var name: String?", "var name: Optional<String>", "var name = nil"], correctAnswear: 1), Question(text: "Какое значение будет у result?\n\nlet result = \"10\" + \"5\"", additionalText: nil, answers: ["15", "\"105\"", "Ошибка компиляции", "\"15\""], correctAnswear: 1), Question(text: "Что такое weak var?", additionalText: nil, answers: ["Переменная только для чтения", "Слабая ссылка, предотвращающая retain cycle", "Переменная с низким приоритетом", "Синоним для optional"], correctAnswear: 1), Question(text: "Что делает этот код?\n\n[1, 2, 3].map {$0 * 2}", additionalText: "map применяет замыкание к каждому элементу массива", answers: [ "Удваивает каждый элемент массива", "Создает массив из двух элементов", "Вызывает ошибку", " Ничего не делает"], correctAnswear: 0), Question(text: "Какой метод вызывается перед появлением контроллера на экране?", additionalText: nil, answers: ["viewDidLoad()", "viewWillAppear()", "viewDidAppear()", "loadView()"], correctAnswear: 1), Question(text: "Какой способ НЕ подходит для возврата на предыдущий экран?", additionalText: nil, answers: [" navigationController?.popViewController(animated: true)","dismiss(animated: true)", " navigationController?.pushViewController(animated: true)", "unwind segue"], correctAnswear: 2), Question(text: "Что делает navigationController?.popViewController(animated: true)?", additionalText: nil, answers: [" Закрывает приложение", "Возвращает на предыдущий экран", "Добавляет новый контроллер в стек", " Перезагружает текущий контроллер"], correctAnswear: 1), Question(text: "Какой метод вызывается только один раз за жизнь ViewController?", additionalText: nil, answers: ["viewWillAppear", " viewDidAppear", "viewDidLoad", "viewWillDisappear"], correctAnswear: 2), Question(text: "Что произойдет при вызове navigationController?.pushViewController(vc, animated: true), если навигационного контроллера нет?", additionalText: nil, answers: [" Приложение упадет (crash)", " Ничего не произойдет (команда проигнорируется)", "Откроется новый контроллер модально", "Вызовется ошибка компиляции"], correctAnswear: 1) ]
    }
    
    private var currentIndex: Int = 0
    private let information = Information()
    private var questions : [Question] = []
    private var answerStatus: [Bool] = []
    
    private let numOfQuestionLabel: UILabel = {
            let label = UILabel()
            label.font = .systemFont(ofSize: 16, weight: .medium)
            label.textColor = .black
            label.textAlignment = .center
            return label
        }()
    
    
    private let questionLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .black
        return label
    }()
    
    private let additionLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .systemGray
        return label
    }()
    
    private var answearButtons: [UIButton] = []
    
    private let answearButton1: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        button.layer.cornerRadius = 12
        button.tag = 0
        return button
    }()
    private let answearButton2: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        button.layer.cornerRadius = 12
        button.tag = 1
        return button
    }()
    private let answearButton3: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        button.layer.cornerRadius = 12
        button.tag = 2
        return button
    }()
    private let answearButton4: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        button.layer.cornerRadius = 12
        button.tag = 3
        return button
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        questions = information.allQuestions
        setupUI()
        setupActions()
        nextQuestion()
    }
    var correctAswersCount = 0
    private func setupUI() {
        view.backgroundColor = UIColor(named: "BackgroundColor")
        view.addSubview(numOfQuestionLabel)
        view.addSubview(questionLabel)
        view.addSubview(additionLabel)
        view.addSubview(answearButton1)
        view.addSubview(answearButton2)
        view.addSubview(answearButton3)
        view.addSubview(answearButton4)
        answearButtons = [answearButton1, answearButton2, answearButton3, answearButton4]
        numOfQuestionLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)}
        questionLabel.snp.makeConstraints { make in
            make.top.equalTo(numOfQuestionLabel.snp.bottom).offset(30)
            make.leading.trailing.equalToSuperview().inset(20)}
        additionLabel.snp.makeConstraints { make in
            make.top.equalTo(questionLabel.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)}
        answearButton1.snp.makeConstraints { make in
            make.top.equalTo(additionLabel.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(50)}
        answearButton2.snp.makeConstraints { make in
            make.top.equalTo(answearButton1.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(50)}
        answearButton3.snp.makeConstraints { make in
            make.top.equalTo(answearButton2.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(50)}
        answearButton4.snp.makeConstraints { make in
            make.top.equalTo(answearButton3.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(50)}
    }
    private func  choseAnswer(selectedIndex: Int) {
        let currentQuestion = questions[currentIndex]
        let isCorrect = (selectedIndex == currentQuestion.correctAnswear)
        let selectedButtton = answearButtons[selectedIndex]
        let correctbutton = answearButtons[currentQuestion.correctAnswear]
        if isCorrect {
            correctAswersCount += 1
            selectedButtton.backgroundColor = .systemGreen
        } else {
            selectedButtton.backgroundColor = .systemRed
            correctbutton.backgroundColor = .systemGreen
        }
        for button in answearButtons {
            button.isEnabled = false
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            [weak self] in
            guard let self = self else { return}
            self.currentIndex += 1
            self.nextQuestion()
            for button in self.answearButtons {
                button.backgroundColor = .systemBlue
                button.isEnabled = true
            }
        }
    }
    private func setupActions() {
        answearButton1.addAction(UIAction { [weak self] _ in self?.choseAnswer(selectedIndex: 0 )},for: .touchUpInside)
        answearButton2.addAction(UIAction { [weak self] _ in self?.choseAnswer(selectedIndex: 1 )},for: .touchUpInside)
        answearButton3.addAction(UIAction { [weak self] _ in self?.choseAnswer(selectedIndex: 2 )},for: .touchUpInside)
        answearButton4.addAction(UIAction { [weak self] _ in self?.choseAnswer(selectedIndex: 3 )},for: .touchUpInside)
    }
    
    func nextQuestion() {
        guard currentIndex < questions.count else {
            let resultVC = resultViewController(correctAnswersCount: correctAswersCount,
                totalQuestionsCount: questions.count       
            )
            resultVC.modalPresentationStyle = .fullScreen
            present(resultVC, animated: true)
            return
        }
        
    
        let question = questions[currentIndex]
        numOfQuestionLabel.text = "Вопрос \(currentIndex + 1) из \(questions.count)"
        questionLabel.text = question.text
        additionLabel.text = question.additionalText ?? ""
        additionLabel.isHidden = question.additionalText == nil
        for(index, button) in answearButtons.enumerated() {
            if index < question.answers.count {
                button.setTitle(question.answers[index], for: .normal)
                button.isHidden = false
                button.backgroundColor = .systemBlue
                button.isEnabled = true
            } else {
                button.isHidden = true
            }
        }
    }

    }


