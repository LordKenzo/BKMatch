//
//  CreateMatchView.swift
//  BKMatch
//
//  View for creating a new match
//

import SwiftUI

struct CreateMatchView: View {
    @EnvironmentObject var matchViewModel: MatchViewModel
    @Binding var isPresented: Bool

    @State private var myTeamName = ""
    @State private var opponentTeamName = ""
    @State private var showingValidationAlert = false
    @State private var validationMessage = ""

    var body: some View {
        NavigationView {
            ZStack {
                // Background
                LinearGradient(
                    gradient: Gradient(colors: [Color.orange.opacity(0.3), Color.blue.opacity(0.3)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 30) {
                    // Header
                    VStack(spacing: 10) {
                        Image(systemName: "sportscourt.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.orange)

                        Text("Create New Match")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("Enter team names to start tracking")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 40)

                    // Form
                    VStack(spacing: 25) {
                        // My Team
                        VStack(alignment: .leading, spacing: 8) {
                            Label("My Team", systemImage: "person.3.fill")
                                .font(.headline)
                                .foregroundColor(.blue)

                            TextField("Enter your team name", text: $myTeamName)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.body)
                                .autocapitalization(.words)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(radius: 2)

                        // VS Divider
                        HStack {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 1)

                            Text("VS")
                                .font(.headline)
                                .foregroundColor(.gray)
                                .padding(.horizontal)

                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 1)
                        }

                        // Opponent Team
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Opponent Team", systemImage: "person.2.fill")
                                .font(.headline)
                                .foregroundColor(.red)

                            TextField("Enter opponent team name", text: $opponentTeamName)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.body)
                                .autocapitalization(.words)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(radius: 2)
                    }
                    .padding(.horizontal)

                    Spacer()

                    // Create Button
                    Button(action: createMatch) {
                        HStack {
                            Image(systemName: "play.fill")
                            Text("Start Match")
                                .fontWeight(.semibold)
                        }
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [Color.blue, Color.purple]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(15)
                        .shadow(radius: 5)
                    }
                    .disabled(myTeamName.isEmpty || opponentTeamName.isEmpty)
                    .opacity((myTeamName.isEmpty || opponentTeamName.isEmpty) ? 0.6 : 1.0)
                    .padding(.horizontal)
                    .padding(.bottom, 30)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
            }
            .alert("Validation Error", isPresented: $showingValidationAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(validationMessage)
            }
        }
    }

    private func createMatch() {
        // Validation
        guard !myTeamName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            validationMessage = "Please enter your team name"
            showingValidationAlert = true
            return
        }

        guard !opponentTeamName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            validationMessage = "Please enter opponent team name"
            showingValidationAlert = true
            return
        }

        // Create match
        matchViewModel.createMatch(
            myTeamName: myTeamName.trimmingCharacters(in: .whitespacesAndNewlines),
            opponentTeamName: opponentTeamName.trimmingCharacters(in: .whitespacesAndNewlines)
        )

        // Dismiss
        isPresented = false
    }
}

struct CreateMatchView_Previews: PreviewProvider {
    static var previews: some View {
        CreateMatchView(isPresented: .constant(true))
            .environmentObject(MatchViewModel())
    }
}
