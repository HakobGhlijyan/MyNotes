//
//  FetchNoteRepo.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

protocol FetchNoteRepo {
    func fetchAllNotes() -> [Note]
}
