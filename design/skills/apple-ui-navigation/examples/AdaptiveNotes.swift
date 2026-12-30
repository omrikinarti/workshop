import SwiftUI

struct Note: Identifiable, Hashable {
    let id: Int
    let folder: String
    let title: String
}

/// One selection drives every width. Narrow windows push the note, wide ones show it beside the list.
struct AdaptiveNotes: View {
    @State private var notes = [
        Note(id: 7, folder: "Fieldwork", title: "River crossing"),
        Note(id: 8, folder: "Fieldwork", title: "North ridge"),
        Note(id: 9, folder: "Travel", title: "Packing list"),
    ]
    @SceneStorage("selectedNote") private var selection: Int?
    @SceneStorage("noteQuery") private var query = ""

    private var results: [Note] {
        query.isEmpty ? notes : notes.filter { $0.title.localizedStandardContains(query) }
    }

    var body: some View {
        NavigationSplitView {
            List(selection: $selection) {
                ForEach(Set(results.map(\.folder)).sorted(), id: \.self) { folder in
                    Section(folder) {
                        ForEach(results.filter { $0.folder == folder }) { Text($0.title).tag($0.id) }
                    }
                }
            }
            .navigationTitle("Notes")
            .searchable(text: $query, prompt: "Search all notes")
            .overlay { if results.isEmpty { ContentUnavailableView.search(text: query) } }
            // Add is a command, so it is a button. A tab is a place.
            .toolbar { Button("New Note", systemImage: "square.and.pencil", action: add) }
        } detail: {
            if let note = notes.first(where: { $0.id == selection }) {
                Text(note.title).navigationTitle(note.title)
            } else if selection != nil {
                // Restored or linked to a note that has since been deleted.
                ContentUnavailableView {
                    Label("Note Not Found", systemImage: "note.text")
                } actions: {
                    Button("Show All Notes") { selection = nil }
                }
            } else {
                ContentUnavailableView("Select a Note", systemImage: "note.text")
            }
        }
    }

    private func add() {
        let id = (notes.map(\.id).max() ?? 0) + 1
        notes.append(Note(id: id, folder: "Fieldwork", title: "New note"))
        query = ""
        selection = id
    }
}
