import SwiftUI
import Combine
import AVFoundation

final class GameViewModel: ObservableObject {
    private enum Constants {
        static let turnsPerRound = 3
        static let maxRounds = 3
        static let pointsPerTurnWin = 10
    }

    @Published var screen: AppScreen = .mainMenu
    @Published var players: [Player] = []
    @Published var deck: [Card] = []
    @Published var playerHands: [UUID: [Card]] = [:]
    @Published var scores: [UUID: Int] = [:]
    @Published var currentPlayerIndex: Int = 0
    @Published var currentRound: Int = 1
    @Published var currentTurn: Int = 1
    @Published var playedCards: [UUID: Card] = [:]
    @Published var matchFinished: Bool = false
    @Published var infoMessage: String?
    @Published var animationsEnabled: Bool = true
    @Published var turnResolved: Bool = false
    @Published var winningPlayerForCurrentTurn: Player?
    @Published var winningCardForCurrentTurn: Card?
    @Published var gameMode: GameMode = .localHighCard
    @Published var lobbyCode: String = ""
    @Published var musicEnabled: Bool = true {
        didSet {
            if musicEnabled {
                playLobbyMusicIfNeeded()
            } else {
                stopMusic()
            }
        }
    }

    private var audioPlayer: AVAudioPlayer?

    init() {
        playLobbyMusicIfNeeded()
    }

    var currentPlayer: Player? {
        guard players.indices.contains(currentPlayerIndex) else { return nil }
        return players[currentPlayerIndex]
    }

    var humanPlayer: Player? {
        players.first
    }

    var isHumanTurn: Bool {
        currentPlayerIndex == 0
    }

    // MARK: - Navigation

    func goToMainMenu() {
        screen = .mainMenu
        playLobbyMusicIfNeeded()
    }

    func beginModeSelect() {
        screen = .modeSelect
    }

    func selectLobbyMode() {
        gameMode = .lobby
        lobbyCode = generateLobbyCode()
        screen = .lobby
        playLobbyMusicIfNeeded()
    }

    func beginPlayerSetup() {
        screen = .playerSetup
    }

    func showHowToPlay() {
        screen = .howToPlay
    }

    func showSettings() {
        screen = .settings
    }

    // MARK: - Game Setup

    func startGame(withPlayerCount count: Int) {
        players = (0..<count).map { index in
            let name = index == 0 ? "You" : "Player \(index + 1)"
            return Player(name: name, color: playerColor(for: index))
        }
        scores = Dictionary(uniqueKeysWithValues: players.map { ($0.id, 0) })
        currentRound = 1
        currentTurn = 1
        matchFinished = false
        setupNewRound()
        stopMusic()
        screen = .gameTable
    }

    func authenticateLobbyAndStart() {
        gameMode = .lobby
        startGame(withPlayerCount: 4)
    }

    private func playerColor(for index: Int) -> Color {
        let palette: [Color] = [.red, .blue, .green, .orange]
        return palette[index % palette.count]
    }

    private func generateLobbyCode() -> String {
        let letters = "ABCDEFGHJKLMNPQRSTUVWXYZ0123456789"
        return String((0..<6).compactMap { _ in letters.randomElement() })
    }

    private func setupNewRound() {
        resetDeck()
        dealHands()
        playedCards.removeAll()
        currentPlayerIndex = 0
        infoMessage = nil
        turnResolved = false
        winningPlayerForCurrentTurn = nil
        winningCardForCurrentTurn = nil
    }

    private func resetDeck() {
        var newDeck: [Card] = []
        for suit in Suit.allCases {
            for rank in Rank.allCases {
                newDeck.append(Card(suit: suit, rank: rank))
            }
        }
        deck = newDeck.shuffled()
    }

    private func drawCard() -> Card? {
        guard !deck.isEmpty else { return nil }
        return deck.removeFirst()
    }

    private func dealHands() {
        guard !players.isEmpty else { return }
        playerHands = [:]
        for player in players {
            var hand: [Card] = []
            for _ in 0..<3 {
                if let card = drawCard() {
                    hand.append(card)
                }
            }
            playerHands[player.id] = hand
        }
    }

    // MARK: - Gameplay

    func playCard(_ card: Card) {
        guard isHumanTurn else { return }
        playCardForCurrentPlayer(card)
    }

    private func playCardForCurrentPlayer(_ card: Card) {
        guard let player = currentPlayer else { return }
        guard var hand = playerHands[player.id] else { return }
        guard let index = hand.firstIndex(of: card) else { return }

        hand.remove(at: index)
        if animationsEnabled {
            withAnimation {
                playerHands[player.id] = hand
            }
        } else {
            playerHands[player.id] = hand
        }

        playedCards[player.id] = card
        advanceAfterPlay()
    }

    private func advanceAfterPlay() {
        if currentPlayerIndex < players.count - 1 {
            currentPlayerIndex += 1
            botPlayIfNeeded()
        } else {
            resolveTurn()
        }
    }

    private func botPlayIfNeeded() {
        guard !matchFinished else { return }
        guard !isHumanTurn else { return }
        guard let player = currentPlayer,
              let hand = playerHands[player.id],
              !hand.isEmpty else {
            return
        }

        if let highest = hand.max(by: { $0.rank.rawValue < $1.rank.rawValue }) {
            playCardForCurrentPlayer(highest)
        }
    }

    private func resolveTurn() {
        guard !playedCards.isEmpty else { return }

        var bestPlayer: Player?
        var bestRank: Rank = .two

        for player in players {
            if let card = playedCards[player.id] {
                if bestPlayer == nil || card.rank > bestRank {
                    bestPlayer = player
                    bestRank = card.rank
                }
            }
        }

        winningPlayerForCurrentTurn = bestPlayer
        winningCardForCurrentTurn = bestPlayer.flatMap { playedCards[$0.id] }

        if let winner = bestPlayer {
            scores[winner.id, default: 0] += Constants.pointsPerTurnWin
            infoMessage = "\(winner.name) wins the turn with \(bestRank.description)."
        } else {
            infoMessage = "No winner this turn."
        }

        turnResolved = true
    }

    private func advanceToNextTurnOrRound() {
        if currentTurn < Constants.turnsPerRound {
            currentTurn += 1
            playedCards.removeAll()
            currentPlayerIndex = 0
        } else if currentRound < Constants.maxRounds {
            currentRound += 1
            currentTurn = 1
            setupNewRound()
        } else {
            matchFinished = true
        }
    }

    func continueAfterTurn() {
        guard turnResolved else { return }
        turnResolved = false
        winningPlayerForCurrentTurn = nil
        winningCardForCurrentTurn = nil
        infoMessage = nil
        advanceToNextTurnOrRound()
    }

    var leadingPlayer: Player? {
        guard !scores.isEmpty else { return nil }
        let sorted = players.sorted { scores[$0.id, default: 0] > scores[$1.id, default: 0] }
        return sorted.first
    }

    func restartGame() {
        startGame(withPlayerCount: players.count)
    }

    private func playLobbyMusicIfNeeded() {
        guard musicEnabled else { return }
        if audioPlayer?.isPlaying == true { return }
        guard let url = Bundle.main.url(forResource: "lobby-music", withExtension: "mp3") else { return }
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = -1
            audioPlayer?.volume = 0.5
            audioPlayer?.play()
        } catch {
        }
    }

    private func stopMusic() {
        audioPlayer?.stop()
    }
}
