# HighStake – Report Sections

## 1. Innovative Concept Development

### 1.1 App Summary

HighStake is a poker-inspired, turn-based card strategy game designed exclusively for Apple tvOS. The entire experience is controlled using the Siri Remote, creating a sit-back, big-screen card game suitable for families, parties, and casual gaming.

The game adapts core poker ideas (card ranks, community cards, hand strength) but removes complex betting mechanics. Instead, players interact through a small set of meaningful actions per turn.

### 1.2 Core Innovation

The main innovation is the shift from money-based betting to **move-based strategy** on a single shared screen:

- Players choose from a limited action set each turn (Draw, Swap, Power Card, End Turn).
- All cards are visible, avoiding the need for companion devices.
- Community cards in the center of the screen act as shared resources.
- Special Power Cards introduce tactical and social dynamics.

This approach preserves the tension and satisfaction of building strong hands while staying accessible for non-gamers in a living-room context.

### 1.3 tvOS-Specific Design

HighStake is tailored to tvOS in several ways:

- Uses focus-based navigation compatible with the Siri Remote.
- UI components are large, well-spaced, and readable from a distance.
- Animations and transitions are optimized for a television context.
- Game pacing supports short sessions and group participation.

### 1.4 Market Context

Several apps inform the design space but do not occupy the same niche:

- **Poker Heat (mobile):** Focuses on competitive online poker with betting mechanics.
- **Simple card games on tvOS:** Demonstrate that cards can work on TV but typically do not use poker-style strategy.
- **Jackbox-style party games:** Show the appeal of shared-screen living-room games, but are not card-based.
- **Texas Hold'em (iOS):** Classic poker implementation, not adapted for a single-screen tvOS experience.

HighStake is differentiated by reimagining poker for a shared-screen, remote-controlled environment rather than porting existing mechanics directly.

---

## 2. Advanced Prototype Development

### 2.1 Prototype Scope

The implemented prototype focuses on a single-screen, local multiplayer experience with the following components:

- Main menu (Play, How to Play, Settings, Exit information).
- Player setup (1–4 players, color-coded identities).
- Game table with player hands and community cards.
- Turn-based action system.
- Simple Power Card mechanics.
- Basic scoring and round progression.

### 2.2 Game Flow

1. Launch into the main menu.
2. Select **Play** and configure the number of players.
3. The game deals cards to each player and to the community.
4. Players take turns choosing actions via the Siri Remote.
5. After all players have acted, the game evaluates hands and assigns a round winner.
6. The scoreboard updates, and the next round can begin.

### 2.3 Power Cards

Power Cards are randomly assigned at the start of each round and include:

- **Peek:** Provides a suggested move based on current cards.
- **Swap+:** Performs multiple swaps between player and community cards.
- **Boost:** Upgrades the rank of one of the player's cards when possible.
- **Block:** Skips the next player's turn.

These effects add variety and depth without overwhelming new players.

---

## 3. User Experience and Interaction Design

### 3.1 Why It Works on tvOS

The UX is designed around the constraints and strengths of television screens:

- Big, high-contrast card designs and typography.
- Clear distinction between community cards and player hands.
- Emphasis on a small number of clearly labeled buttons.
- Turn indicators and color-coding to reduce confusion.

### 3.2 Interaction Model

- Remote focus is used to select buttons representing actions.
- A single click triggers the action for the current player.
- On-screen prompts indicate whose turn it is and what happened.
- Round result overlays summarize outcomes and provide next-step options.

### 3.3 Design Guidelines

The prototype aligns with tvOS Human Interface Guidelines by:

- Using generous spacing and large touch targets.
- Providing clear visual hierarchy between header, table, and controls.
- Using motion and color sparingly to highlight important elements.

---

## 4. Technical Implementation

### 4.1 Architecture

The app uses a **SwiftUI + MVVM** architecture:

- **Models:** `Card`, `Player`, `Suit`, `Rank`, `PowerCardType`, `HandRank`, `AppScreen`.
- **View model:** `GameViewModel` as a central `ObservableObject` managing state, turn logic, dealing, power cards, and scoring.
- **Views:** `ContentView` orchestrates navigation between `MainMenuView`, `PlayerSetupView`, `HowToPlayView`, `SettingsView`, and `GameTableView`.

### 4.2 Core Systems

- **Deck management:** A standard 52-card deck is generated and shuffled each round.
- **Dealing:** Each player receives a small hand of face-up cards; community cards are dealt to the center.
- **Actions:** Methods on `GameViewModel` handle draw, swap, power card use, and turn advancement.
- **Scoring:** A simplified poker evaluation awards rankings such as High Card, Pair, Two Pair, Three of a Kind, Full House, and Four of a Kind.

### 4.3 Animations and Feedback

- Optional animations (toggled in Settings) wrap card changes in `withAnimation`.
- Visual feedback includes highlighted current player panels and an overlay for round results.

---

## 5. Evaluation and Future Work

### 5.1 Current Prototype Strengths

- Demonstrates a complete, looped game flow from menu to repeated rounds.
- Clearly illustrates the concept of move-based poker strategy on tvOS.
- Provides a concrete basis for usability testing and further iteration.

### 5.2 Limitations

- Hand evaluation is simplified and does not yet include straights or flushes.
- Power Card effects are implemented in a basic, prototype-friendly way.
- Visual design focuses on clarity rather than final production polish.

### 5.3 Future Enhancements

- Extend hand evaluation to full poker rules.
- Add richer animations, sound effects, and themeable card decks.
- Introduce tutorials, achievements, and alternate game modes.
- Explore accessibility features such as larger text modes and colorblind-friendly palettes.
