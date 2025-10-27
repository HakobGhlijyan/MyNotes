//
//  NoteDetailView.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/27/25.
//


import SwiftUI

struct NoteDetailView: View {
    @StateObject var vm: NoteDetailViewModel
    
    @State private var isEditing = false
    @State private var draftTitle: String = ""
    @State private var draftBody: String = ""
    
    var body: some View {
        Group {
            if isEditing {
                Form {
                    Section("Заголовок") {
                        TextField("Введите заголовок", text: $draftTitle)
                    }
                    Section("Текст") {
                        TextEditor(text: $draftBody)
                            .frame(minHeight: 200)
                    }
                }
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(vm.note.title)
                            .font(.title2)
                            .bold()
                        Text(vm.note.body)
                            .font(.body)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                    }
                }
                .padding()
            }
        }
        .navigationTitle(isEditing ? "Редактирование" : "Заметка")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(isEditing)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if isEditing {
                    Button("Сохранить") {
                        let newNote = Note(id: vm.note.id, title: draftTitle, body: draftBody)
                        vm.updateNote(noteID: vm.note.id, note: newNote)
                        vm.note = newNote
                        isEditing = false
                    }
                } else {
                    Button("Изменить") {
                        isEditing = true
                        draftTitle = vm.note.title
                        draftBody = vm.note.body
                    }
                }
            }
            if isEditing {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Отмена") {
                        isEditing = false
                    }
                }
            }
        }
    }
}
