//
//  Note.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/25/25.
//

import Foundation

struct Note: Identifiable, Hashable {
    let id: String = UUID().uuidString
    var title: String
    var body: String
}
