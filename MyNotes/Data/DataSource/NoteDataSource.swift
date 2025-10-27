//
//  NoteDataSource.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

protocol NoteDataSource {
    func createNote(note: Note)
    func fetchNotes() -> [Note]
    func updateNote(_ noteID: String, note: Note)
    func deleteNote(_ noteID: String)
}
