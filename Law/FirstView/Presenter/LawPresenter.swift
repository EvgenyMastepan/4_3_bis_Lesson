//
//  LawViewPresenter.swift
//  Law
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import Foundation

protocol LawViewProtocol: AnyObject {
    func success()
}

class LawPresenter {
    private let lawData = Law.getData()
    weak var view: LawViewProtocol?
    
    func getLaws() {
        view?.success()
    }
    func countOfLaws() -> Int {
        lawData.count
    }
    func getLaw(at index: Int) -> Law? {
        if (index >= 0) && (index < lawData.count) {
            return lawData[index]
        } else { return nil }
    }
}
