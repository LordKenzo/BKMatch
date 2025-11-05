//
//  GameView.swift
//  BKMatch
//
//  Main game view with court, gestures, and controls
//

import SwiftUI

struct GameView: View {
    @EnvironmentObject var matchViewModel: MatchViewModel
    @Environment(\.dismiss) var dismiss

    @State private var dragStart: CGPoint?
    @State private var dragEnd: CGPoint?
    @State private var showingShotIndicator = false
    @State private var isThreePointMode = false
    @State private var lastShotResult: String?

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 0) {
                    // Top controls and scoreboard
                    topControlsSection(width: geometry.size.width)
                        .frame(height: geometry.size.height * 0.15)

                    // Basketball court
                    courtSection(geometry: geometry)
                        .frame(height: geometry.size.height * 0.70)

                    // Bottom controls
                    bottomControlsSection(width: geometry.size.width)
                        .frame(height: geometry.size.height * 0.15)
                }

                // Shot indicator
                if showingShotIndicator, let start = dragStart, let end = dragEnd {
                    shotIndicatorView(start: start, end: end)
                }

                // Shot result feedback
                if let result = lastShotResult {
                    shotResultFeedback(result: result)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    matchViewModel.pauseTimer()
                    dismiss()
                }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Exit")
                    }
                    .foregroundColor(.white)
                }
            }
        }
        .toolbarBackground(Color.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    // MARK: - Top Controls Section
    private func topControlsSection(width: CGFloat) -> some View {
        VStack(spacing: 8) {
            // Timer
            HStack {
                Spacer()

                Button(action: {
                    matchViewModel.toggleTimer()
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: matchViewModel.currentMatch?.isRunning == true ? "pause.circle.fill" : "play.circle.fill")
                        Text(timeString(from: matchViewModel.gameTime))
                            .font(.system(size: 24, weight: .bold, design: .monospaced))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.orange)
                    .cornerRadius(20)
                }

                Spacer()
            }

            // Scoreboard
            scoreboardView()
        }
        .padding(.horizontal)
    }

    private func scoreboardView() -> some View {
        guard let match = matchViewModel.currentMatch else {
            return AnyView(EmptyView())
        }

        return AnyView(
            HStack(spacing: 20) {
                // My Team
                teamScoreView(
                    team: match.myTeam,
                    score: match.score(for: match.myTeam),
                    isHighlighted: true
                )

                Text(":")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)

                // Opponent Team
                teamScoreView(
                    team: match.opponentTeam,
                    score: match.score(for: match.opponentTeam),
                    isHighlighted: false
                )
            }
            .padding()
            .background(Color.white.opacity(0.1))
            .cornerRadius(12)
        )
    }

    private func teamScoreView(team: Team, score: Int, isHighlighted: Bool) -> some View {
        VStack(spacing: 4) {
            Text(team.name)
                .font(.caption)
                .foregroundColor(isHighlighted ? .orange : .white)
                .lineLimit(1)

            Text("\(score)")
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundColor(.white)
        }
        .frame(minWidth: 80)
    }

    // MARK: - Court Section
    private func courtSection(geometry: GeometryProxy) -> some View {
        let courtWidth = geometry.size.width * 0.85
        let courtHeight = geometry.size.height * 0.70

        return ZStack {
            BasketballCourtView(
                width: courtWidth,
                height: courtHeight
            )
            .gesture(
                DragGesture(minimumDistance: 20)
                    .onChanged { value in
                        dragStart = value.startLocation
                        dragEnd = value.location
                        showingShotIndicator = true
                    }
                    .onEnded { value in
                        handleShotGesture(start: value.startLocation, end: value.location)
                        showingShotIndicator = false
                    }
            )

            // Team labels on sides
            if let match = matchViewModel.currentMatch {
                teamLabels(match: match, courtHeight: courtHeight)
            }
        }
    }

    private func teamLabels(match: Match, courtHeight: CGFloat) -> some View {
        ZStack {
            // Top team
            if match.myTeam.side == .top || match.opponentTeam.side == .top {
                let topTeam = match.myTeam.side == .top ? match.myTeam : match.opponentTeam
                Text(topTeam.name)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(8)
                    .background(topTeam.isMyTeam ? Color.blue : Color.red)
                    .cornerRadius(8)
                    .position(x: 40, y: courtHeight * 0.1)
                    .rotationEffect(.degrees(-90))
            }

            // Bottom team
            if match.myTeam.side == .bottom || match.opponentTeam.side == .bottom {
                let bottomTeam = match.myTeam.side == .bottom ? match.myTeam : match.opponentTeam
                Text(bottomTeam.name)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(8)
                    .background(bottomTeam.isMyTeam ? Color.blue : Color.red)
                    .cornerRadius(8)
                    .position(x: 40, y: courtHeight * 0.9)
                    .rotationEffect(.degrees(-90))
            }
        }
    }

    // MARK: - Bottom Controls Section
    private func bottomControlsSection(width: CGFloat) -> some View {
        HStack(spacing: 30) {
            // Shot type toggle
            Button(action: {
                isThreePointMode.toggle()
            }) {
                VStack(spacing: 4) {
                    Text(isThreePointMode ? "3PT" : "2PT")
                        .font(.system(size: 24, weight: .bold))
                    Text("Shot Mode")
                        .font(.caption2)
                }
                .foregroundColor(.white)
                .frame(width: 100, height: 70)
                .background(isThreePointMode ? Color.green : Color.blue)
                .cornerRadius(12)
            }

            // Stats button
            Button(action: {
                // TODO: Show stats sheet
            }) {
                VStack(spacing: 4) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 24))
                    Text("Stats")
                        .font(.caption2)
                }
                .foregroundColor(.white)
                .frame(width: 100, height: 70)
                .background(Color.purple)
                .cornerRadius(12)
            }

            // Undo button
            Button(action: {
                undoLastShot()
            }) {
                VStack(spacing: 4) {
                    Image(systemName: "arrow.uturn.backward")
                        .font(.system(size: 24))
                    Text("Undo")
                        .font(.caption2)
                }
                .foregroundColor(.white)
                .frame(width: 100, height: 70)
                .background(Color.orange)
                .cornerRadius(12)
            }
        }
        .padding()
    }

    // MARK: - Shot Indicator
    private func shotIndicatorView(start: CGPoint, end: CGPoint) -> some View {
        Path { path in
            path.move(to: start)
            path.addLine(to: end)
        }
        .stroke(Color.yellow, lineWidth: 3)
        .shadow(color: .yellow, radius: 5)
    }

    // MARK: - Shot Result Feedback
    private func shotResultFeedback(result: String) -> some View {
        VStack {
            Text(result)
                .font(.system(size: 40, weight: .bold))
                .foregroundColor(.white)
                .padding(20)
                .background(result.contains("MADE") ? Color.green : Color.red)
                .cornerRadius(20)
                .shadow(radius: 10)
        }
        .transition(.scale.combined(with: .opacity))
        .animation(.spring(), value: lastShotResult)
    }

    // MARK: - Helper Functions
    private func handleShotGesture(start: CGPoint, end: CGPoint) {
        guard let match = matchViewModel.currentMatch else { return }

        // Determine direction and result
        let direction = end.y - start.y
        let isTowardsBasket = (start.y < end.y) // Shooting down
        let isAwayFromBasket = (start.y > end.y) // Shooting up

        // Determine which team is shooting based on position
        let shootingTeamId: UUID
        let shotResult: ShotResult

        if start.y < match.myTeam.side == .top ? 100 : 300 {
            // Top half - top team shooting
            shootingTeamId = match.myTeam.side == .top ? match.myTeam.id : match.opponentTeam.id
            shotResult = isTowardsBasket ? .missed : .made
        } else {
            // Bottom half - bottom team shooting
            shootingTeamId = match.myTeam.side == .bottom ? match.myTeam.id : match.opponentTeam.id
            shotResult = isAwayFromBasket ? .missed : .made
        }

        let shotType: ShotType = isThreePointMode ? .threePoint : .twoPoint

        // Record the shot
        matchViewModel.recordShot(
            type: shotType,
            result: shotResult,
            position: start,
            teamId: shootingTeamId
        )

        // Show feedback
        let points = shotResult == .made ? (shotType == .threePoint ? "3" : "2") : "0"
        lastShotResult = shotResult == .made ? "✓ MADE \(points)PT" : "✗ MISSED"

        // Clear feedback after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            lastShotResult = nil
        }
    }

    private func undoLastShot() {
        guard var match = matchViewModel.currentMatch, !match.shots.isEmpty else { return }
        match.shots.removeLast()
        matchViewModel.currentMatch = match
    }

    private func timeString(from timeInterval: TimeInterval) -> String {
        let minutes = Int(timeInterval) / 60
        let seconds = Int(timeInterval) % 60
        let deciseconds = Int((timeInterval.truncatingRemainder(dividingBy: 1)) * 10)
        return String(format: "%02d:%02d.%01d", minutes, seconds, deciseconds)
    }
}

struct GameView_Previews: PreviewProvider {
    static var previews: some View {
        let viewModel = MatchViewModel()
        viewModel.createMatch(myTeamName: "My Team", opponentTeamName: "Opponents")

        return NavigationView {
            GameView()
                .environmentObject(viewModel)
        }
    }
}
