import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.12, green: 0.1, blue: 0.28), Color(red: 0.03, green: 0.03, blue: 0.11)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                header
                gameField
                controls
            }
            .padding()
        }
        .contentShape(Rectangle())
        .onTapGesture {
            viewModel.registerMissTap()
        }
        .sheet(isPresented: $viewModel.showResults) {
            ResultSheet(
                score: viewModel.score,
                highScore: viewModel.highScore,
                restartAction: viewModel.startGame
            )
            .presentationDetents([.medium])
        }
    }

    private var header: some View {
        HStack {
            statCard(title: "TIME", value: "\(max(0, Int(viewModel.timeRemaining.rounded())))")
            statCard(title: "SCORE", value: "\(viewModel.score)")
            statCard(title: "COMBO", value: "x\(max(viewModel.combo, 1))")
        }
    }

    private var gameField: some View {
        GeometryReader { geo in
            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 24)
                    .fill(.white.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(.white.opacity(0.15), lineWidth: 1)
                    )

                if viewModel.gameActive {
                    targetButton
                        .position(
                            x: viewModel.targetPosition.x * geo.size.width,
                            y: viewModel.targetPosition.y * geo.size.height
                        )
                        .scaleEffect(viewModel.targetScale)
                } else {
                    VStack(spacing: 10) {
                        Text("TapBlitz")
                            .font(.system(size: 42, weight: .heavy, design: .rounded))
                        Text("Tap the glowing orb fast for 30 seconds")
                            .foregroundStyle(.white.opacity(0.8))
                        Text("Best: \(viewModel.highScore)")
                            .fontWeight(.bold)
                            .padding(.top, 8)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
        .frame(height: 460)
    }

    private var targetButton: some View {
        Button(action: viewModel.tapTarget) {
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [.yellow, .orange, .pink],
                            center: .center,
                            startRadius: 5,
                            endRadius: 42
                        )
                    )
                    .frame(width: 80, height: 80)
                Circle()
                    .stroke(.white.opacity(0.8), lineWidth: 3)
                    .frame(width: 84, height: 84)
            }
            .shadow(color: .pink.opacity(0.5), radius: 20)
        }
        .buttonStyle(.plain)
    }

    private var controls: some View {
        HStack(spacing: 12) {
            Button(viewModel.gameActive ? "Restart" : "Start Game") {
                viewModel.startGame()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(.green.opacity(0.9), in: RoundedRectangle(cornerRadius: 14))
            .fontWeight(.bold)

            Button(viewModel.soundEnabled ? "Sound On" : "Sound Off") {
                viewModel.toggleSound()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(.blue.opacity(0.9), in: RoundedRectangle(cornerRadius: 14))
            .fontWeight(.bold)
        }
        .foregroundStyle(.white)
    }

    private func statCard(title: String, value: String) -> some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.75))
            Text(value)
                .font(.title2.bold())
        }
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(.white.opacity(0.1), in: RoundedRectangle(cornerRadius: 14))
        .foregroundStyle(.white)
    }
}

private struct ResultSheet: View {
    let score: Int
    let highScore: Int
    let restartAction: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Text("Time's Up!")
                .font(.largeTitle.bold())
            Text("Score: \(score)")
                .font(.title2)
            Text("Best: \(highScore)")
                .foregroundStyle(.secondary)

            Button("Play Again") {
                dismiss()
                restartAction()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(.green, in: RoundedRectangle(cornerRadius: 12))
            .foregroundStyle(.white)
            .fontWeight(.bold)
        }
        .padding(24)
    }
}

#Preview {
    ContentView()
}
