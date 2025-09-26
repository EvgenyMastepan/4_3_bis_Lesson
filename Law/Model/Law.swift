//
//  LawModel.swift
//  Law
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import Foundation

struct Law {
    let id = UUID().uuidString
    let number: String
    let name: String
    let text: String
    let description: String
    
    static func getData() -> [Law] {[
        Law(number: "105", name: "Убийство", text: "mjntrbe", description: "mtynrbe"),
        Law(number: "111", name: "Нанесение тяжких телесных", text: "mjntrbe", description: "mtynrbe"),
        Law(number: "158", name: "Кража", text: "mjntrbe", description: "mtynrbe"),
        Law(number: "159", name: "Мошенничество", text: "mjntrbe", description: "mtynrbe"),
        Law(number: "161", name: "Разбой", text: "mjntrbe", description: "mtynrbe"),
        Law(number: "186", name: "Фальшивомонетничество", text: "mjntrbe", description: "mtynrbe"),
        Law(number: "228", name: "Распространение наркотиков", text: "mjntrbe", description: "mtynrbe"),
    ]}
}
