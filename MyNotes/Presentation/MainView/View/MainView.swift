//
//  ContentView.swift
//  MyNotes
//
//  Created by Hakob Ghlijyan on 10/25/25.
//

import SwiftUI

struct MainView: View {
    @StateObject private var vm = Assembly.createMainViewModel()
    
    @State private var path = NavigationPath()
     
    @State private var isPresentingAdd = false
    @State private var draftTitle: String = ""
    @State private var draftBody: String = ""
    
    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(vm.notes) { note in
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
            .onAppear {
                vm.fetchNotes()
            }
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
                                vm.createNote(title: draftTitle, body: draftBody)
                                isPresentingAdd.toggle()
                                draftTitle = ""
                                draftBody = ""
                            }
                            .disabled(draftTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && draftBody.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                    }
                }
            }
            .navigationDestination(for: Note.self) { note in
                if let index = vm.notes.firstIndex(of: note) {
                    NoteDetailView(vm: Assembly.createNoteDetailViewModel(note: vm.notes[index]))
                } else {
                    Text("Заметка не найдена")
                }
            }
        }
    }
    
    private func deleteNotes(at offsets: IndexSet) {
        //1. delete in context, after ->
        offsets.forEach { index in
            let deleteNote = vm.notes[index]
            vm.deleteNote(noteID: deleteNote.id)
        }
        //2. delete in published array in ViewModel
        vm.notes.remove(atOffsets: offsets)

    }
}

#Preview {
    MainView()
}
