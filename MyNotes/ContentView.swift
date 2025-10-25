//
//  ContentView.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/25/25.
//

import SwiftUI

struct Note: Identifiable, Hashable {
    let id: String = UUID().uuidString
    var title: String
    var body: String
}

struct ContentView: View {
    @State private var path = NavigationPath()
    @State private var notes: [Note] = [
        Note(title: "Покупки", body: "Молоко, хлеб, яйца"),
        Note(title: "Идея", body: "Сделать приложение для заметок"),
        Note(title: "Звонок", body: "Позвонить врачу в 15:00")
    ]
    
    @State private var isPresentingAdd = false
    @State private var draftTitle: String = ""
    @State private var draftBody: String = ""
    
    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(notes) { note in
                    NavigationLink(value: note) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(note.title)
                                .font(.headline)
                            Text(note.body)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .onDelete(perform: deleteNotes)
            }
            .navigationTitle("Заметки")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Добавить заметку")
                }
            }
            .sheet(isPresented: $isPresentingAdd) {
                NavigationStack {
                    Form {
                        Section("Заголовок") {
                            TextField("Введите заголовок", text: $draftTitle)
                        }
                        Section("Текст") {
                            TextEditor(text: $draftBody)
                                .frame(minHeight: 160)
                        }
                    }
                    .navigationTitle("Новая заметка")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Отмена") {
                                draftTitle = ""
                                draftBody = ""
                                isPresentingAdd = false
                            }
                        }
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Сохранить") {
                               
                            }
                            .disabled(draftTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && draftBody.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                    }
                }
            }
            .navigationDestination(for: Note.self) { note in
                if let index = notes.firstIndex(of: note) {
                    NoteDetailView(note: notes[index])
                } else {
                    Text("Заметка не найдена")
                }
            }
        }
    }
    
    private func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}

struct NoteDetailView: View {
    var note: Note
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
                        Text(note.title)
                            .font(.title2)
                            .bold()
                        Text(note.body)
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
                        isEditing = false
                    }
                } else {
                    Button("Изменить") {
                        isEditing = true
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
