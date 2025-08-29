//
//  QuizBrain.swift
//  Quizzler-iOS13
//
//  Created by Bárbara Letelier on 28-08-25.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

import Foundation

struct QuizBrain {
    // 👇 Preguntas de opción múltiple (3 alternativas, 1 correcta)
    let quiz: [Question] = [
        Question(q: "Which is the largest organ in the human body?", a: ["Heart", "Skin", "Large Intestine"], correctAnswer: "Skin"),
        Question(q: "Five dollars is worth how many nickels?", a: ["25", "50", "100"], correctAnswer: "100"),
        Question(q: "What do the letters in the GMT time zone stand for?", a: ["Global Meridian Time", "Greenwich Mean Time", "General Median Time"], correctAnswer: "Greenwich Mean Time"),
        Question(q: "What is the French word for 'hat'?", a: ["Chapeau", "Écharpe", "Bonnet"], correctAnswer: "Chapeau"),
        Question(q: "In past times, what would a gentleman keep in his fob pocket?", a: ["Notebook", "Handkerchief", "Watch"], correctAnswer: "Watch"),
        Question(q: "How would one say goodbye in Spanish?", a: ["Au Revoir", "Adiós", "Salir"], correctAnswer: "Adiós"),
        Question(q: "Which of these colours is NOT featured in the logo for Google?", a: ["Green", "Orange", "Blue"], correctAnswer: "Orange"),
        Question(q: "What alcoholic drink is made from molasses?", a: ["Rum", "Whisky", "Gin"], correctAnswer: "Rum"),
        Question(q: "What type of animal was Harambe?", a: ["Panda", "Gorilla", "Crocodile"], correctAnswer: "Gorilla"),
        Question(q: "Where is Tasmania located?", a: ["Indonesia", "Australia", "Scotland"], correctAnswer: "Australia")
    ]

    private(set) var questionNumber = 0
    private(set) var score = 0

    private var currentOrder: [Int] = []
    
    // MARK: - Lecturas para la View
    func getQuestionText() -> String { quiz[questionNumber].text }
    mutating func getAnswers() -> [String] {
            // Genera un orden aleatorio solo si hace falta
            if currentOrder.count != quiz[questionNumber].answers.count {
                currentOrder = Array(quiz[questionNumber].answers.indices).shuffled()
            }
            return currentOrder.map { quiz[questionNumber].answers[$0] }
        }
    func getProgress() -> Float {
        Float(questionNumber + 1) / Float(quiz.count)
    }
    func getScore() -> Int { score }

    // MARK: - Lógica
        mutating func checkAnswer(index: Int) -> Bool {
            // 'index' viene del tag del botón (posición visual)
            let chosenOriginalIndex = currentOrder[index]
            let ok = (chosenOriginalIndex == quiz[questionNumber].correctIndex)
            if ok { score += 1 }
            return ok
        }
    // 👇 helper para mensaje final
       func finalMessage() -> String {
           let ratio = Float(score) / Float(quiz.count)
           switch ratio {
           case 0.9...: return "¡Excelente! 🎉"
           case 0.7..<0.9: return "¡Muy bien! 💪"
           case 0.5..<0.7: return "¡Bien! Sigue practicando 🙂"
           default: return "¡A por otra ronda! 🚀"
           }
       }


    // Avance
        mutating func nextQuestion() -> Bool {
            if questionNumber + 1 < quiz.count {
                questionNumber += 1
                currentOrder = []        // 💡 resetea barajado para la siguiente
                return true
            } else {
                return false
            }
        }
}
