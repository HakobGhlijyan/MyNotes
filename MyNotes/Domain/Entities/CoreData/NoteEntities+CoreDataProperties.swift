//
//  NoteEntities+CoreDataProperties.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/27/25.
//
//

public import Foundation
public import CoreData


public typealias NoteEntitiesCoreDataPropertiesSet = NSSet

extension NoteEntities {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<NoteEntities> {
        return NSFetchRequest<NoteEntities>(entityName: "NoteEntities")
    }

    @NSManaged public var date: Date?
    @NSManaged public var id: String?
    @NSManaged public var text: String?
    @NSManaged public var title: String?

}

extension NoteEntities : Identifiable {

}
