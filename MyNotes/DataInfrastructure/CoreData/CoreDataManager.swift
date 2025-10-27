//
//  CoreDataManager.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/26/25.
//

import Foundation
import CoreData

final class CoreDataManager: NoteDataSource {
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func createNote(note: Note) {
        let _/*savedNote*/ = NoteMapper.toEntity(note, context: context)
        try? context.save()
    }
    
    func fetchNotes() -> [Note] {
        let request = NoteEntities.fetchRequest()
        if let notes = try? context.fetch(request) {
            let notesDomain = notes.compactMap {
                NoteMapper.toDomain(entity: $0)
            }
            return notesDomain
        }
        return []
    }
    
    func updateNote(_ noteID: String, note: Note) {
        let request = NoteEntities.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", noteID)

        if let notes = try? context.fetch(request), !notes.isEmpty, let resultNote = notes.first {
            resultNote.title = note.title
            resultNote.text = note.body
            resultNote.date = Date()
            try? context.save()
        }
    }
    
    func deleteNote(_ noteID: String) {
        let request = NoteEntities.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", noteID)
        
        if let notes = try? context.fetch(request), !notes.isEmpty, let resultNote = notes.first {
            context.delete(resultNote)
            try? context.save()
        }
    }
}
