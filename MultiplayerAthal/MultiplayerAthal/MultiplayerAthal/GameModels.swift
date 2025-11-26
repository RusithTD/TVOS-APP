import SwiftUI

enum Suit: String, CaseIterable {
    case hearts = "♥︎"
    case diamonds = "♦︎"
    case clubs = "♣︎"
    case spades = "♠︎"
}

enum Rank: Int, CaseIterable, Comparable, CustomStringConvertible {
    case two = 2, three, four, five, six, seven, eight, nine, ten
    case jack = 11, queen, king, ace

    var description: String {
        switch self {
        case .jack:
            return "J"
        case .queen:
            return "Q"
        case .king:
            return "K"
        case .ace:
            return "A"
        default:
            return String(rawValue)
        }
    }

    static func < (lhs: Rank, rhs: Rank) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

struct Card: Identifiable, Equatable {
    let id = UUID()
    let suit: Suit
    let rank: Rank
}

struct Player: Identifiable, Equatable {
    let id = UUID()
    var name: String
    var color: Color
}

enum PowerCardType: String, CaseIterable, Identifiable {
    case peek
    case swapPlus
    case boost
    case block

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .peek:
            return "Peek"
        case .swapPlus:
            return "Swap+"
        case .boost:
            return "Boost"
        case .block:
            return "Block"
        }
    }

    var description: String {
        switch self {
        case .peek:
            return "Highlights a suggested move for this turn."
        case .swapPlus:
            return "Swap two of your cards with community cards."
        case .boost:
            return "Increase rank of one of your cards."
        case .block:
            return "Skip the next player's turn."
        }
    }
}

enum HandRank: Int, Comparable {
    case highCard = 1
    case pair
    case twoPair
    case threeOfAKind
    case fullHouse
    case fourOfAKind

    static func < (lhs: HandRank, rhs: HandRank) -> Bool {
        lhs.rawValue < rhs.rawValue
    }

    var displayName: String {
        switch self {
        case .highCard:
            return "High Card"
        case .pair:
            return "One Pair"
        case .twoPair:
            return "Two Pair"
        case .threeOfAKind:
            return "Three of a Kind"
        case .fullHouse:
            return "Full House"
        case .fourOfAKind:
            return "Four of a Kind"
        }
    }
}

enum GameMode {
    case localHighCard
    case onlineMatch
    case lobby
}

enum AppScreen {
    case mainMenu
    case modeSelect
    case lobby
    case playerSetup
    case howToPlay
    case settings
    case gameTable
}
