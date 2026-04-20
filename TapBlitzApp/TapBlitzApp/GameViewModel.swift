import SwiftUI
import AVFoundation

@MainActor
final class GameViewModel: ObservableObject {
    @Published var timeRemaining: Double = 30
    @Published var score: Int = 0
    @Published var highScore: Int = UserDefaults.standard.integer(forKey: "highScore")
    @Published var combo: Int = 0
    @Published var targetPosition: CGPoint = CGPoint(x: 0.5, y: 0.5)
    @Published var targetScale: CGFloat = 1
    @Published var gameActive = false
    @Published var showResults = false
    @Published var soundEnabled = true

    private var gameTimer: Timer?
    private var animationTimer: Timer?

    func startGame() {
        score = 0
        combo = 0
        timeRemaining = 30
        showResults = false
        gameActive = true

        randomizeTarget()
        pulseTarget()

        gameTimer?.invalidate()
        gameTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.timeRemaining -= 0.1
            if self.timeRemaining <= 0 {
                self.endGame()
            }
        }
    }

    func tapTarget() {
        guard gameActive else { return }

        combo += 1
        let comboBonus = min(combo / 5, 5)
        score += 1 + comboBonus
        if soundEnabled {
            AudioServicesPlaySystemSound(1104)
        }

        randomizeTarget()
    }

    func registerMissTap() {
        guard gameActive else { return }
        combo = 0
        if soundEnabled {
            AudioServicesPlaySystemSound(1520)
        }
    }

    func toggleSound() {
        soundEnabled.toggle()
    }

    private func endGame() {
        gameActive = false
        gameTimer?.invalidate()
        animationTimer?.invalidate()

        if score > highScore {
            highScore = score
            UserDefaults.standard.set(highScore, forKey: "highScore")
        }

        showResults = true
    }

    private func randomizeTarget() {
        withAnimation(.spring(response: 0.25, dampingFraction: 0.7)) {
            targetPosition = CGPoint(
                x: CGFloat.random(in: 0.15...0.85),
                y: CGFloat.random(in: 0.2...0.85)
            )
        }
    }

    private func pulseTarget() {
        animationTimer?.invalidate()
        animationTimer = Timer.scheduledTimer(withTimeInterval: 0.6, repeats: true) { [weak self] _ in
            guard let self, self.gameActive else { return }
            withAnimation(.easeInOut(duration: 0.3)) {
                self.targetScale = self.targetScale == 1 ? 1.12 : 1
            }
        }
    }
}
