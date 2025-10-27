//
//  NoteDetailViewModel.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/27/25.
//

import SwiftUI
import Combine

final class NoteDetailViewModel: ObservableObject {
    private let updateUseCase: UpdateNoteUseCase
    @Published var note: Note
    
    init(updateUseCase: UpdateNoteUseCase, note: Note) {
        self.updateUseCase = updateUseCase
        self.note = note
    }
    
    func updateNote(noteID: String, note: Note) {
        updateUseCase.execute(noteID: noteID, note: note)
    }
}
