//
//  DeleteNoteUseCase.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

protocol DeleteNoteUseCase {
    func execute(noteID: String)
}

final class DeleteNoteUseCaseImpl: DeleteNoteUseCase {
    private let repository: DeleteNoteRepo
    
    init(repository: DeleteNoteRepo) {
        self.repository = repository
    }
    func execute(noteID: String) {
        repository.deleteNote(noteID: noteID)
    }
}
