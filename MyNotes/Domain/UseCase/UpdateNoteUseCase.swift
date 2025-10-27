//
//  UpdateNoteUseCase.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

protocol UpdateNoteUseCase {
    func execute(noteID: String, note: Note)
}

final class UpdateNoteUseCaseImpl: UpdateNoteUseCase {
    private let repository: UpdateNoteRepo
    
    init(repository: UpdateNoteRepo) {
        self.repository = repository
    }
    
    func execute(noteID: String, note: Note) {
        repository.updateNote(noteID: noteID, note: note)
    }
}
