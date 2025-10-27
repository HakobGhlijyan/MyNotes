//
//  NoteMapper.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/27/25.
//

import Foundation
import CoreData

struct NoteMapper {
    // This is make model example note -> convert to noteEntities -> for save Context CoreData
    static func toEntity(_ note: Note, context: NSManagedObjectContext) -> NoteEntities {
        let entity = NoteEntities(context: context)
        entity.id = note.id
        entity.title = note.title
        entity.text = note.body
        entity.date = Date()
        return entity
    }
    // This is make model example note <- convert to noteEntities -> for reed this note
    static func toDomain(entity: NoteEntities) -> Note {
        let noteID = entity.id ?? UUID().uuidString
        let noteTitle = entity.title ?? ""
        let noteBody = entity.text ?? ""
        return Note(id: noteID, title: noteTitle, body: noteBody)
    }
}
