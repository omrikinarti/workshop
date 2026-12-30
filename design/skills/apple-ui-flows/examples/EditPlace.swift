import SwiftUI

/// A bounded edit: validates on Save, moves focus to the problem, keeps the other fields,
/// and asks about unsaved work only when there is some.
struct EditPlace: View {
    enum Field { case name, postcode }

    let original: (name: String, postcode: String)
    let save: (String, String) async throws -> Void
    @State private var name: String
    @State private var postcode: String
    @State private var postcodeError: String?
    @State private var saveError: String?
    @State private var isSaving = false
    @State private var confirmsDiscard = false
    @FocusState private var focus: Field?
    @Environment(\.dismiss) private var dismiss

    /// Pass `postcodeError` to preview the error state.
    init(name: String, postcode: String, postcodeError: String? = nil, save: @escaping (String, String) async throws -> Void) {
        original = (name, postcode)
        self.save = save
        _name = State(initialValue: name)
        _postcode = State(initialValue: postcode)
        _postcodeError = State(initialValue: postcodeError)
    }

    private var hasChanges: Bool { name != original.name || postcode != original.postcode }

    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("Name", text: $name).focused($focus, equals: .name)
                }
                Section {
                    TextField("Postcode", text: $postcode).focused($focus, equals: .postcode)
                } header: {
                    Text("Postcode")
                } footer: {
                    if let postcodeError {
                        Label(postcodeError, systemImage: "exclamationmark.circle").foregroundStyle(.red)
                    }
                }
                if let saveError {
                    Section { Label(saveError, systemImage: "wifi.exclamationmark") }
                }
            }
            .disabled(isSaving)
            .navigationTitle("Edit Place")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { if hasChanges { confirmsDiscard = true } else { dismiss() } }
                        .confirmationDialog("Discard your changes?", isPresented: $confirmsDiscard, titleVisibility: .visible) {
                            Button("Discard Changes", role: .destructive) { dismiss() }
                            Button("Keep Editing", role: .cancel) {}
                        }
                }
                ToolbarItem(placement: .confirmationAction) {
                    // One request at a time. Progress appears where the person tapped.
                    if isSaving { ProgressView() } else { Button("Save") { Task { await commit() } }.disabled(!hasChanges) }
                }
            }
        }
        .interactiveDismissDisabled(hasChanges)
    }

    private func commit() async {
        guard postcode.count == 5, postcode.allSatisfy(\.isNumber) else {
            postcodeError = "Enter 5 digits, such as 90210."
            focus = .postcode
            AccessibilityNotification.Announcement(postcodeError ?? "").post()
            return
        }
        postcodeError = nil
        saveError = nil
        isSaving = true
        defer { isSaving = false }
        do {
            try await save(name, postcode)
            dismiss()
        } catch {
            saveError = "Not saved. Check your connection and save again."
        }
    }
}
