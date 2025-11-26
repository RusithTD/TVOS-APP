import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        Group {
            switch viewModel.screen {
            case .mainMenu:
                MainMenuView(viewModel: viewModel)
            case .modeSelect:
                ModeSelectView(viewModel: viewModel)
            case .lobby:
                LobbyView(viewModel: viewModel)
            case .playerSetup:
                PlayerSetupView(viewModel: viewModel)
            case .howToPlay:
                HowToPlayView(viewModel: viewModel)
            case .settings:
                SettingsView(viewModel: viewModel)
            case .gameTable:
                GameTableView(viewModel: viewModel)
            }
        }
    }
}
