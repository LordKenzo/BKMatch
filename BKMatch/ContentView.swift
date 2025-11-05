//
//  ContentView.swift
//  BKMatch
//
//  Main navigation view
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var matchViewModel: MatchViewModel
    @State private var showingMatchSetup = false

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Text("🏀 BKMatch")
                    .font(.system(size: 48, weight: .bold))

                Text("Basketball Match Analysis")
                    .font(.headline)
                    .foregroundColor(.secondary)

                if matchViewModel.currentMatch != nil {
                    NavigationLink(destination: GameView()) {
                        Label("Continue Match", systemImage: "play.circle.fill")
                            .font(.title2)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }

                    Button(action: {
                        matchViewModel.endMatch()
                    }) {
                        Label("End Match", systemImage: "stop.circle")
                            .font(.title3)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.red.opacity(0.2))
                            .foregroundColor(.red)
                            .cornerRadius(12)
                    }
                }

                Button(action: {
                    showingMatchSetup = true
                }) {
                    Label("New Match", systemImage: "plus.circle.fill")
                        .font(.title2)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }

                Spacer()
            }
            .padding()
            .navigationBarHidden(true)
            .sheet(isPresented: $showingMatchSetup) {
                CreateMatchView(isPresented: $showingMatchSetup)
                    .environmentObject(matchViewModel)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(MatchViewModel())
    }
}
