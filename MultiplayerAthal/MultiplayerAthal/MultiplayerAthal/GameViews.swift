import SwiftUI

struct MainMenuView: View {
    @ObservedObject var viewModel: GameViewModel
    @State private var showExitInfo = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.15, green: 0.0, blue: 0.05)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 32) {
                VStack(spacing: 8) {
                    Text("HighStake")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)
                    HStack(spacing: 12) {
                        Image(systemName: "suit.spade.fill")
                        Image(systemName: "suit.heart.fill")
                        Image(systemName: "suit.club.fill")
                        Image(systemName: "suit.diamond.fill")
                    }
                    .font(.title2)
                    .foregroundColor(.red)
                }

                VStack(spacing: 20) {
                    Button {
                        viewModel.beginModeSelect()
                    } label: {
                        Label("Play", systemImage: "play.fill")
                            .font(.title3.weight(.semibold))
                    }
                    .cardMenuButton(primary: true)

                    Button {
                        viewModel.showHowToPlay()
                    } label: {
                        Label("How to Play", systemImage: "questionmark.circle")
                            .font(.title3.weight(.semibold))
                    }
                    .cardMenuButton()

                    Button {
                        viewModel.showSettings()
                    } label: {
                        Label("Settings", systemImage: "gearshape")
                            .font(.title3.weight(.semibold))
                    }
                    .cardMenuButton()

                    Button {
                        showExitInfo = true
                    } label: {
                        Label("Exit", systemImage: "xmark.circle")
                            .font(.title3.weight(.semibold))
                    }
                    .cardMenuButton()
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 28)
                        .fill(Color.white.opacity(0.06))
                        .overlay(
                            RoundedRectangle(cornerRadius: 28)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                )
            }
            .padding(40)
        }
        .alert("Exit HighStake", isPresented: $showExitInfo) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("On tvOS, apps do not quit themselves. Press the TV button on the Siri Remote to leave the app.")
        }
    }
}

struct ModeSelectView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.15, green: 0.0, blue: 0.05)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 32) {
                Text("Select Mode")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)

                VStack(spacing: 20) {
                    Button {
                        viewModel.beginPlayerSetup()
                    } label: {
                        HStack {
                            Image(systemName: "person.3.fill")
                            Text("Multiplayer")
                        }
                        .font(.title3.weight(.semibold))
                    }
                    .cardMenuButton(primary: true)

                    Button {
                        viewModel.selectLobbyMode()
                    } label: {
                        HStack {
                            Image(systemName: "rectangle.3.group")
                            Text("Custom Lobby (Code)")
                        }
                        .font(.title3.weight(.semibold))
                    }
                    .cardMenuButton()
                }

                Button("Back") {
                    viewModel.goToMainMenu()
                }
                .cardMenuButton()
            }
            .padding(40)
        }
    }
}

struct LobbyView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.15, green: 0.0, blue: 0.05)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 28) {
                Text("Custom Lobby")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)

                VStack(spacing: 16) {
                    Text("Share this lobby code with other players:")
                        .foregroundColor(.white)
                    Text(viewModel.lobbyCode)
                        .font(.largeTitle)
                        .bold()
                        .padding(.vertical, 12)
                        .padding(.horizontal, 24)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white)
                        )
                        .foregroundColor(.black)
                    Text("When everyone is ready, authenticate to join the match.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white.opacity(0.9))
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 28)
                        .fill(Color.white.opacity(0.06))
                        .overlay(
                            RoundedRectangle(cornerRadius: 28)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                )

                VStack(spacing: 16) {
                    Button("Authenticate & Start") {
                        viewModel.authenticateLobbyAndStart()
                    }
                    .cardMenuButton(primary: true)

                    Button("Back") {
                        viewModel.beginModeSelect()
                    }
                    .cardMenuButton()
                }
            }
            .padding(40)
        }
    }
}

struct PlayerSetupView: View {
    @ObservedObject var viewModel: GameViewModel
    @State private var playerCount: Int = 2

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.15, green: 0.0, blue: 0.05)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 28) {
                Text("Player Setup")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)

                VStack(spacing: 20) {
                    Text("Number of Players: \(playerCount)")
                        .foregroundColor(.white)
                    HStack(spacing: 24) {
                        Button("-") {
                            if playerCount > 1 {
                                playerCount -= 1
                            }
                        }
                        .buttonStyle(.bordered)

                        Button("+") {
                            if playerCount < 4 {
                                playerCount += 1
                            }
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 28)
                        .fill(Color.white.opacity(0.06))
                        .overlay(
                            RoundedRectangle(cornerRadius: 28)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                )

                Button("Start Game") {
                    viewModel.startGame(withPlayerCount: playerCount)
                }
                .cardMenuButton(primary: true)

                Button("Back") {
                    viewModel.goToMainMenu()
                }
                .cardMenuButton()
            }
            .padding(40)
        }
    }
}

struct HowToPlayView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.15, green: 0.0, blue: 0.05)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 28) {
                Text("How to Play")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)

                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("From the main menu choose **Play**, then select either **Multiplayer** or **Custom Lobby (Code)**. In this prototype both start the same local match.")
                        Text("Next, choose how many total players will be at the table (up to 4).")
                        Text("Each round, everyone receives 3 cards. You are Player 1 at the bottom of the screen.")
                        Text("On your turn, select **one card from your hand**. The other players automatically reveal cards from their own hands.")
                        Text("When all cards for the turn are on the table, the **highest card wins 10 points**. The winning card is highlighted and the scoreboard updates.")
                        Text("There are **3 turns per round** and **3 rounds per match**. After the final round, the player with the highest score wins.")
                    }
                    .foregroundColor(.white)
                    .padding(24)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.white.opacity(0.04))
                            .overlay(
                                RoundedRectangle(cornerRadius: 24)
                                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 40)
                }

                Button("Back") {
                    viewModel.goToMainMenu()
                }
                .cardMenuButton()
            }
            .padding(40)
        }
    }
}

struct SettingsView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.15, green: 0.0, blue: 0.05)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 24) {
                Text("Settings")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)

                VStack(spacing: 16) {
                    Toggle("Enable Animations", isOn: $viewModel.animationsEnabled)
                        .toggleStyle(.switch)
                        .tint(.red)
                        .frame(maxWidth: 400)
                        .foregroundColor(.white)

                    Toggle("Lobby Music", isOn: $viewModel.musicEnabled)
                        .toggleStyle(.switch)
                        .tint(.red)
                        .frame(maxWidth: 400)
                        .foregroundColor(.white)
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.white.opacity(0.06))
                        .overlay(
                            RoundedRectangle(cornerRadius: 24)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                )

                Button("Back") {
                    viewModel.goToMainMenu()
                }
                .cardMenuButton()
            }
            .padding(40)
        }
    }
}

// MARK: - Shared Card-Themed Button Style

private struct CardMenuButtonModifier: ViewModifier {
    let primary: Bool

    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 28)
            .padding(.vertical, 16)
            .frame(maxWidth: 520)
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(primary ? Color.white : Color.white.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Color.white.opacity(primary ? 0.0 : 0.4), lineWidth: 1)
                    )
            )
            .foregroundColor(primary ? .black : .white)
    }
}

private extension View {
    func cardMenuButton(primary: Bool = false) -> some View {
        modifier(CardMenuButtonModifier(primary: primary))
    }
}

struct GameTableView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.purple.opacity(0.9), Color.black.opacity(0.9)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            ScrollView(.vertical) {
                HStack(alignment: .top, spacing: 24) {
                    VStack(spacing: 16) {
                        header
                        playedCardsRow
                        if viewModel.turnResolved && !viewModel.matchFinished {
                            HStack {
                                Button(nextButtonTitle) {
                                    viewModel.continueAfterTurn()
                                }
                                .buttonStyle(.borderedProminent)
                                Spacer()
                            }
                            .padding(.top, 24)
                        }
                        if let message = viewModel.infoMessage {
                            Text(message)
                                .font(.callout)
                                .foregroundColor(.yellow)
                                .padding(.top, 8)
                        }
                        currentPlayerHand
                        if viewModel.matchFinished {
                            finalResult
                        }
                        Spacer(minLength: 40)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    scoreboard
                }
                .padding(.horizontal)
                .padding(.vertical, 32)
                .padding(.bottom, 40)
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("HighStake")
                    .font(.title)
                    .bold()
                Text("Round \(viewModel.currentRound) of 3 · Turn \(viewModel.currentTurn) of 3")
                    .font(.subheadline)
            }
            Spacer()
            Button("Home") {
                viewModel.goToMainMenu()
            }
            .buttonStyle(.bordered)
        }
    }

    private var scoreboard: some View {
        VStack(alignment: .trailing, spacing: 16) {
            ForEach(viewModel.players) { player in
                VStack(alignment: .trailing, spacing: 6) {
                    Text(player.name)
                        .font(.headline)
                        .foregroundColor(.white)
                    Text("Score: \(viewModel.scores[player.id, default: 0])")
                        .font(.title3)
                        .bold()
                        .foregroundColor(.white)
                }
                .padding(.vertical, 12)
                .padding(.horizontal, 20)
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(player.color.opacity(viewModel.currentPlayer?.id == player.id ? 0.95 : 0.6))
                        .shadow(color: .black.opacity(0.4), radius: 8, x: 0, y: 4)
                )
            }
        }
        .frame(width: 260, alignment: .trailing)
        .padding(.top, 24)
    }

    private var roundTurnInfo: some View {
        Text("Round \(viewModel.currentRound) of 3 · Turn \(viewModel.currentTurn) of 3")
            .font(.headline)
            .foregroundColor(.white)
    }

    private var playedCardsRow: some View {
        let players = viewModel.players
        let p1 = players.first
        let p2 = players.count > 1 ? players[1] : nil
        let p3 = players.count > 2 ? players[2] : nil
        let p4 = players.count > 3 ? players[3] : nil

        return VStack(spacing: 8) {
            ZStack {
                // Central wooden table
                RoundedRectangle(cornerRadius: 32)
                    .fill(LinearGradient(colors: [Color(red: 0.93, green: 0.78, blue: 0.49),
                                                  Color(red: 0.82, green: 0.63, blue: 0.35)],
                                         startPoint: .top, endPoint: .bottom))
                    .frame(width: 640, height: 360)
                    .shadow(radius: 10)

                // Played cards for this turn only (cross layout inside the table)
                VStack(spacing: 28) {
                    if let top = p3 {
                        playedCardView(for: top)
                    } else {
                        Spacer().frame(height: 0)
                    }

                    HStack {
                        if let left = p2 {
                            playedCardView(for: left)
                        }
                        Spacer()
                        if let right = p4 {
                            playedCardView(for: right)
                        }
                    }

                    if let bottom = p1 {
                        playedCardView(for: bottom)
                    }
                }
                .frame(width: 520, height: 260)

                // Folded 3-card stacks around the table (names only)
                if let topPlayer = p3 {
                    let remaining = viewModel.playerHands[topPlayer.id]?.count ?? 0
                    VStack(spacing: 6) {
                        foldedHorizontalStack(count: remaining)
                        Text(topPlayer.name)
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .offset(y: -300)
                }

                if let leftPlayer = p2 {
                    let remaining = viewModel.playerHands[leftPlayer.id]?.count ?? 0
                    VStack(spacing: 4) {
                        Text(leftPlayer.name)
                            .font(.caption)
                            .foregroundColor(.white)
                        foldedVerticalStack(count: remaining)
                    }
                    .offset(x: -380)
                }

                if let rightPlayer = p4 {
                    let remaining = viewModel.playerHands[rightPlayer.id]?.count ?? 0
                    VStack(spacing: 4) {
                        Text(rightPlayer.name)
                            .font(.caption)
                            .foregroundColor(.white)
                        foldedVerticalStack(count: remaining)
                    }
                    .offset(x: 380)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 360, maxHeight: 360)
        }
    }

    private var currentPlayerHand: some View {
        VStack(spacing: 8) {
            if let player = viewModel.humanPlayer, !viewModel.matchFinished {
                Text(player.name == "You" ? "Your Hand" : "\(player.name)'s Hand")
                    .font(.headline)
                    .foregroundColor(.white)

                let hand = viewModel.playerHands[player.id] ?? []

                ZStack {
                    ForEach(Array(hand.enumerated()), id: \.element.id) { pair in
                        let index = pair.offset
                        let card = pair.element
                        let mid = (hand.count - 1) / 2
                        let delta = index - mid

                        Button {
                            viewModel.playCard(card)
                        } label: {
                            CardView(card: card)
                        }
                        .buttonStyle(.plain)
                        .disabled(!viewModel.isHumanTurn)
                        .rotationEffect(.degrees(Double(delta) * 6))
                        .offset(x: CGFloat(delta * 70),
                                y: CGFloat(abs(delta)) * 4)
                    }
                }
                .frame(height: 220)
                .padding(.top, 4)
                .padding(.bottom, 24)
            }
        }
    }

    private var finalResult: some View {
        VStack(spacing: 12) {
            if let winner = viewModel.leadingPlayer {
                Text("Winner: \(winner.name)")
                    .font(.title2)
                    .bold()
                    .foregroundColor(.white)
            } else {
                Text("No winner")
                    .foregroundColor(.white)
            }
            Button("Main Menu") {
                viewModel.goToMainMenu()
            }
            .buttonStyle(.bordered)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 40)
    }
    
    private var nextButtonTitle: String {
        if viewModel.currentRound == 3 && viewModel.currentTurn == 3 {
            return "Finish Match"
        } else if viewModel.currentTurn == 3 {
            return "Next Round"
        } else {
            return "Next Turn"
        }
    }

    private func playedCardView(for player: Player) -> some View {
        Group {
            if let card = viewModel.playedCards[player.id] {
                ZStack {
                    CardView(card: card)
                    if viewModel.turnResolved && viewModel.winningPlayerForCurrentTurn?.id == player.id {
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.yellow, lineWidth: 6)
                            .shadow(color: .yellow, radius: 10)
                    }
                }
                .scaleEffect(0.8)
            } else {
                Rectangle()
                    .fill(Color.clear)
                    .frame(width: 96, height: 144)
            }
        }
    }

    private func foldedHorizontalStack(count: Int) -> some View {
        HStack(spacing: -18) {
            ForEach(0..<count, id: \.self) { index in
                let mid = max((count - 1) / 2, 0)
                let delta = index - mid
                CardBackView()
                    .frame(width: 80, height: 50)
                    .rotationEffect(.degrees(90 + Double(delta) * 5))
            }
        }
    }

    private func foldedVerticalStack(count: Int) -> some View {
        VStack(spacing: -18) {
            ForEach(0..<count, id: \.self) { index in
                let mid = max((count - 1) / 2, 0)
                let delta = index - mid
                CardBackView()
                    .frame(width: 50, height: 80)
                    .rotationEffect(.degrees(Double(-delta) * 6))
            }
        }
    }
}

struct CardView: View {
    let card: Card

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(LinearGradient(colors: [Color.white.opacity(0.9), Color.gray.opacity(0.3)], startPoint: .top, endPoint: .bottom))
                .shadow(radius: 4)
            VStack(spacing: 8) {
                Text(card.rank.description)
                    .font(.title2)
                    .bold()
                Image(systemName: suitSymbolName)
                    .font(.title)
            }
            .foregroundColor(card.suit == .hearts || card.suit == .diamonds ? .red : .primary)
        }
        .frame(width: 120, height: 180)
    }

    private var suitSymbolName: String {
        switch card.suit {
        case .hearts:
            return "suit.heart.fill"
        case .diamonds:
            return "suit.diamond.fill"
        case .clubs:
            return "suit.club.fill"
        case .spades:
            return "suit.spade.fill"
        }
    }
}

struct CardBackView: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(LinearGradient(colors: [Color.gray.opacity(0.8), Color.black.opacity(0.8)], startPoint: .top, endPoint: .bottom))
                .shadow(radius: 4)
            Text("?")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
        }
        .frame(width: 120, height: 180)
    }
}
