//
//  DetailLawViewController.swift
//  Law
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

class DetailLawViewController: UIViewController {
    
    var law: Law?
    
    lazy var number: UILabel = {
        $0.font = UIFont.systemFont(ofSize: 20)
        $0.textColor = .yellow
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UILabel())
    
    lazy var name: UILabel = {
        $0.font = UIFont.systemFont(ofSize: 20)
        $0.textColor = .white
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UILabel())
    
    lazy var text: UILabel = {
        $0.font = UIFont.systemFont(ofSize: 14)
        $0.textColor = .white
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UILabel())
    
    lazy var descText: UILabel = {
        $0.font = UIFont.systemFont(ofSize: 8)
        $0.textColor = .yellow
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UILabel())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setupContent()
        setupUI()
    }
    
    private func setupContent() {
        number.text = law?.number
        name.text = law?.name
        text.text = law?.text
        descText.text = law?.description
    }
    
    private func setupUI() {
        view.addSubview(number)
        view.addSubview(name)
        view.addSubview(text)
        view.addSubview(descText)
        NSLayoutConstraint.activate([
            number.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            number.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 15),
            number.widthAnchor.constraint(equalToConstant: 50),
            number.heightAnchor.constraint(equalToConstant: 50),
            
            name.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            name.leadingAnchor.constraint(equalTo: number.trailingAnchor, constant: 5),
            name.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -15),
            name.heightAnchor.constraint(equalToConstant: 50),
            
            text.topAnchor.constraint(equalTo: number.bottomAnchor, constant: 15),
            text.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 15),
            text.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -15),
            text.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -150),
            
            descText.topAnchor.constraint(equalTo: text.bottomAnchor, constant: 15),
            descText.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 15),
            descText.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -15),
            descText.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -15),
        ])
    }
    
}
