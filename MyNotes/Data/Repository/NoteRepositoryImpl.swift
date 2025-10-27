//
//  NoteRepositoryImpl.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

final class NoteRepositoryImpl: CreateNoteRepo, DeleteNoteRepo, FetchNoteRepo, UpdateNoteRepo {
    private let dataSource: NoteDataSource
    
    init(dataSource: NoteDataSource) {
        self.dataSource = dataSource
    }
    
    func createNote(note: Note) {
        dataSource.createNote(note: note)
    }
    
    func deleteNote(noteID: String) {
        dataSource.deleteNote(noteID)
    }
    
    func fetchAllNotes() -> [Note] {
        dataSource.fetchNotes()
    }
    
    func updateNote(noteID: String, note: Note) {
        dataSource.updateNote(noteID, note: note)
    }
}
