//
//  UpdateNoteRepo.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

protocol UpdateNoteRepo {
    func updateNote(noteID: String, note: Note)
}
