//
//  ViewController.swift
//  Quizzler-iOS13
//
//  Created by Angela Yu on 12/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet var answerButtons: [UIButton]!

    var quizBrain = QuizBrain()

    // 👇 Haptics
    private let feedback = UINotificationFeedbackGenerator()

    override func viewDidLoad() {
        super.viewDidLoad()
        feedback.prepare()
        updateUI()
    }

    @IBAction func answerButtonPressed(_ sender: UIButton) {
        let userAnswerIndex = sender.tag
        let userGotItRight = quizBrain.checkAnswer(index: userAnswerIndex)

        // Color + haptic
        sender.backgroundColor = userGotItRight ? .systemGreen : .systemRed
        feedback.notificationOccurred(userGotItRight ? .success : .error)

        // Bloquea durante el feedback
        answerButtons.forEach { $0.isEnabled = false }

        let hasNext = quizBrain.nextQuestion()
        let selector: Selector = hasNext ? #selector(updateUI) : #selector(showFinalScore)

        Timer.scheduledTimer(timeInterval: 0.4,
                             target: self,
                             selector: selector,
                             userInfo: nil,
                             repeats: false)
    }

    @objc func updateUI() {
        questionLabel.text = quizBrain.getQuestionText()
        progressBar.progress = quizBrain.getProgress()
        scoreLabel.text = "Score: \(quizBrain.getScore())"

        // 👇 ahora getAnswers() es mutating
        let answers = quizBrain.getAnswers()

        for (i, btn) in answerButtons.enumerated() {
            btn.tag = i
            btn.setTitle(answers[i], for: .normal)
            btn.backgroundColor = .clear
            btn.isEnabled = true
        }
        feedback.prepare()
    }

    @objc func showFinalScore() {
        let msg = "Tu score final es \(quizBrain.getScore())/\(quizBrain.quiz.count)\n\(quizBrain.finalMessage())"
        let alert = UIAlertController(title: "Quiz terminado", message: msg, preferredStyle: .alert)

        let restart = UIAlertAction(title: "Reiniciar", style: .default) { _ in
            self.quizBrain = QuizBrain()
            self.updateUI()
        }
        alert.addAction(restart)
        present(alert, animated: true)
    }
}
