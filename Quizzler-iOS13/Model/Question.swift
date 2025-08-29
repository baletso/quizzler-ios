//
//  Question.swift
//  Quizzler-iOS13
//
//  Created by Bárbara Letelier on 28-08-25.
//  Copyright © 2025 The App Brewery. All rights reserved.
//
import Foundation

struct Question {
    let text: String
    let answers: [String]
    let correctIndex: Int

    init(q: String, a: [String], correctAnswer: String) {
        text = q
        answers = a
        correctIndex = a.firstIndex(of: correctAnswer) ?? 0
    }
}
