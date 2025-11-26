# HighStake (MultiplayerAthal)

HighStake is a poker-inspired, turn-based card strategy prototype built for Apple tvOS using SwiftUI.

## Features

- Up to 4 local players on a single screen.
- Community cards and face-up player hands.
- Turn-based actions: Draw, Swap, use Power Cards, End Turn.
- Simple hand evaluation (pairs and sets) and round-based scoring.
- Basic animations for dealing and swapping cards.
- Siri Remote–friendly UI with large buttons and focusable elements.

## Requirements

- Xcode (recent version with tvOS SDK)
- Apple TV simulator or device

## Running the App

1. Open `MultiplayerAthal.xcodeproj` in Xcode.
2. Select the `MultiplayerAthal` target and ensure the platform is set to **tvOS**.
3. Choose an Apple TV simulator.
4. Build and run.

## High-Level Game Loop

1. From the main menu, choose **Play** and select the number of players.
2. Each round:
   - Cards are dealt to players and to the community.
   - Players take turns using their actions (Draw, Swap, Power Card, End Turn).
   - After all players have taken a turn, the best hand wins the round.
3. The scoreboard tracks wins across rounds.

For concept, UX, and technical details, see:

- `PocketPokerTV_PitchOutline.md`
- `PocketPokerTV_ReportSections.md`
