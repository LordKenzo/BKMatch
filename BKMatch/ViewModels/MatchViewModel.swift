//
//  MatchViewModel.swift
//  BKMatch
//
//  Main view model for match management
//

import Foundation
import Combine

class MatchViewModel: ObservableObject {
    @Published var currentMatch: Match?
    @Published var gameTime: TimeInterval = 0

    private var timer: Timer?

    // Create new match
    func createMatch(myTeamName: String, opponentTeamName: String) {
        let myTeam = Team(name: myTeamName, isMyTeam: true, side: .bottom)
        let opponentTeam = Team(name: opponentTeamName, isMyTeam: false, side: .top)

        currentMatch = Match(myTeam: myTeam, opponentTeam: opponentTeam)
        gameTime = 0
    }

    // Timer management
    func startTimer() {
        guard var match = currentMatch else { return }
        match.isRunning = true
        currentMatch = match

        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, var match = self.currentMatch else { return }
            match.elapsedTime += 0.1
            self.currentMatch = match
            self.gameTime = match.elapsedTime
        }
    }

    func pauseTimer() {
        guard var match = currentMatch else { return }
        match.isRunning = false
        currentMatch = match
        timer?.invalidate()
        timer = nil
    }

    func toggleTimer() {
        if currentMatch?.isRunning == true {
            pauseTimer()
        } else {
            startTimer()
        }
    }

    // Shot management
    func recordShot(type: ShotType, result: ShotResult, position: CGPoint, teamId: UUID) {
        guard var match = currentMatch else { return }

        let shot = Shot(type: type, result: result, position: position, teamId: teamId)
        match.shots.append(shot)
        currentMatch = match
    }

    // Team side management
    func setTeamSide(_ team: Team, side: TeamSide) {
        guard var match = currentMatch else { return }

        if team.id == match.myTeam.id {
            match.myTeam.side = side
            // Set opponent to opposite side
            match.opponentTeam.side = side == .top ? .bottom : .top
        } else {
            match.opponentTeam.side = side
            // Set my team to opposite side
            match.myTeam.side = side == .top ? .bottom : .top
        }

        currentMatch = match
    }

    // End match
    func endMatch() {
        pauseTimer()
        currentMatch = nil
        gameTime = 0
    }

    // Get current attacking team based on side
    func getTeamForSide(_ side: TeamSide) -> Team? {
        guard let match = currentMatch else { return nil }
        if match.myTeam.side == side {
            return match.myTeam
        } else if match.opponentTeam.side == side {
            return match.opponentTeam
        }
        return nil
    }

    deinit {
        timer?.invalidate()
    }
}
