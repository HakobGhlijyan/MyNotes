//
//  FetchNotesUseCase.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation

protocol FetchNotesUseCase {
    func execute() -> [Note]
}

final class FetchNotesUseCaseImpl: FetchNotesUseCase {
    private let repository: FetchNoteRepo
    
    init(repository: FetchNoteRepo) {
        self.repository = repository
    }
    
    func execute() -> [Note] {
        repository.fetchAllNotes()
    }
}
