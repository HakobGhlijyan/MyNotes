//
//  CreateNoteUseCase.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

protocol CreateNoteUseCase {
    func execute(note: Note)
}

final class CreateNoteUseCaseImpl: CreateNoteUseCase {
    private let repository: CreateNoteRepo
    
    init(repository: CreateNoteRepo) {
        self.repository = repository
    }
    
    func execute(note: Note) {
        repository.createNote(note: note)
    }
}
