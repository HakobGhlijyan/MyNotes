//
//  Assembly.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/27/25.
//

import Foundation
import CoreData

final class Assembly {
    static func createMainViewModel() -> MainViewModel {
        let context = PersistenceController()
        
        let dataSourceIml = CoreDataManager(context: context.container.viewContext)
        
        let noteRepoImpl = NoteRepositoryImpl(dataSource: dataSourceIml)
        
        let fetchNotesUseCase = FetchNotesUseCaseImpl(repository: noteRepoImpl)
        let createNoteUseCase = CreateNoteUseCaseImpl(repository: noteRepoImpl)
        let deleteNoteUseCase = DeleteNoteUseCaseImpl(repository: noteRepoImpl)
        
        return MainViewModel(
            createUseCase: createNoteUseCase,
            fetchNotesUseCase: fetchNotesUseCase,
            deleteNoteUseCase: deleteNoteUseCase
        )
    }
    
    static func createNoteDetailViewModel(note: Note) -> NoteDetailViewModel {
        let context = PersistenceController()
        
        let dataSourceIml = CoreDataManager(context: context.container.viewContext)
        
        let noteRepoImpl = NoteRepositoryImpl(dataSource: dataSourceIml)

        let updateUseCase = UpdateNoteUseCaseImpl(repository: noteRepoImpl)
        
        return NoteDetailViewModel(updateUseCase: updateUseCase, note: note)
    }
}
