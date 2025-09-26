//
//  ViewController.swift
//  Law
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

class LawViewController: UIViewController, LawViewProtocol {
    var presenter: LawPresenter!
    lazy var lawTable: UITableView = {
        $0.register(UITableViewCell.self, forCellReuseIdentifier: "LawCell")
        $0.dataSource = self
        $0.delegate = self
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UITableView())

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        presenter = LawPresenter()
        presenter.view = self
        presenter.getLaws()
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(lawTable)
        NSLayoutConstraint.activate([
            lawTable.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            lawTable.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            lawTable.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            lawTable.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
        ])
    }
    
    func success() {
        lawTable.reloadData()
    }
    
}

extension LawViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        presenter.countOfLaws()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LawCell", for: indexPath)
        var config = cell.defaultContentConfiguration()
        config.text = presenter.getLaw(at: indexPath.row)?.name
        config.secondaryText = presenter.getLaw(at: indexPath.row)?.number
        cell.contentConfiguration = config
        
        return cell
    }
}

extension LawViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let detailLaw = presenter.getLaw(at: indexPath.row)
        let detailVC = DetailLawViewController()
        detailVC.law = detailLaw
        navigationController?.pushViewController(detailVC, animated: true)

        
    }
}
