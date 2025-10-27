//
//  MainViewModel.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/27/25.
//

import SwiftUI
import Combine

final class MainViewModel: ObservableObject {
    @Published var notes: [Note] = []
    
    private let createUseCase: CreateNoteUseCase
    private let fetchNotesUseCase: FetchNotesUseCase
    private let deleteNoteUseCase: DeleteNoteUseCase
    
    init(createUseCase: CreateNoteUseCase, fetchNotesUseCase: FetchNotesUseCase, deleteNoteUseCase: DeleteNoteUseCase) {
        self.createUseCase = createUseCase
        self.fetchNotesUseCase = fetchNotesUseCase
        self.deleteNoteUseCase = deleteNoteUseCase
    }
    
    func createNote(title: String, body: String) {
        createUseCase.execute(note: Note(title: title, body: body))
        fetchNotes()
    }
    
    func fetchNotes() {
        notes = fetchNotesUseCase.execute()
    }
    
    func deleteNote(noteID: String) {
        deleteNoteUseCase.execute(noteID: noteID)
    }
}
