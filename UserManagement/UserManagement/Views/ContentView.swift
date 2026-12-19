
import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = UserViewModel()

    @State private var showDeleteAlert = false
    @State private var showErrorAlert = false
    @State private var userToDelete: User?

    var body: some View {
        NavigationStack {
            Form {
                userDetailsSection
                usersSection
            }
            .navigationTitle("User Management")
            .task {
                await viewModel.loadUsers()
            }
            .onChange(of: viewModel.errorMessage) { _, newValue in
                showErrorAlert = newValue != nil
            }
            .alert("Delete User?", isPresented: $showDeleteAlert) {
                Button("Cancel", role: .cancel) {
                    userToDelete = nil
                }

                Button("Delete", role: .destructive) {
                    confirmDelete()
                }
            } message: {
                Text("Are you sure you want to delete this user?")
            }
            .alert("Something went wrong", isPresented: $showErrorAlert) {
                Button("OK", role: .cancel) {
                    viewModel.errorMessage = nil
                }
            } message: {
                Text(viewModel.errorMessage ?? "Unknown error")
            }
            .safeAreaInset(edge: .bottom) {
                statusMessage
            }
        }
    }

    private var userDetailsSection: some View {
        Section("User Details") {
            TextField("Enter your name", text: $viewModel.name)
                .textInputAutocapitalization(.words)
                .autocorrectionDisabled()

            Toggle("Active user", isOn: $viewModel.isActive)

            HStack {
                Button(viewModel.isEditing ? "Update User" : "Save User") {
                    Task {
                        await viewModel.saveUser()
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isLoading)

                if viewModel.isEditing {
                    Button("Cancel") {
                        viewModel.clearForm()
                    }
                }
            }
        }
    }

    private var usersSection: some View {
        Section {
            if viewModel.isLoading && viewModel.users.isEmpty {
                ProgressView("Loading users...")
            } else if viewModel.users.isEmpty {
                Text("No users available")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(viewModel.users) { user in
                    userRow(user)
                }
            }
        } header: {
            HStack {
                Text("Users")
                Spacer()

                Button {
                    Task {
                        await viewModel.loadUsers()
                    }
                } label: {
                    Image(systemName: "arrow.clockwise")
                }
            }
        }
    }

    private func userRow(_ user: User) -> some View {
        HStack(spacing: 12) {
            Button {
                viewModel.select(user)
            } label: {
                VStack(alignment: .leading, spacing: 4) {
                    Text(user.name)

                    Text("ID: \(user.id)")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(user.active ? "Active" : "Inactive")
                        .font(.caption)
                        .foregroundStyle(
                            user.active ? .green : .secondary
                        )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Spacer()

            Button(role: .destructive) {
                userToDelete = user
                showDeleteAlert = true
            } label: {
                Image(systemName: "trash")
            }
            .buttonStyle(.borderless)
            .accessibilityLabel("Delete \(user.name)")
        }
    }

    private func confirmDelete() {
        guard let user = userToDelete else { return }

        Task {
            await viewModel.deleteUser(user)
        }

        userToDelete = nil
    }

    @ViewBuilder
    private var statusMessage: some View {
        if let message = viewModel.statusMessage {
            Text(message)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(.bar)
        }
    }
}

#Preview {
    ContentView()
}

