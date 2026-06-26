# Connect Four (TDD)

A small command-line Connect Four game written in Ruby and built test-first.

## Pieces

| Marker | Piece      |
| ------ | ---------- |
| 🔴     | Player X   |
| 🟡     | Player O   |
| ⚫     | empty cell |

## Requirements

- Ruby 2.7.8
- Bundler

## Setup

```bash
bundle install
```

## Running the tests

```bash
bundle exec rspec
```

## Running the linter (RuboCop + rubocop-rspec)

```bash
bundle exec rubocop
```

## Playing the game

```bash
bundle exec ruby lib/connect_four.rb
```

Then enter a column number from `0` to `6` each turn. The first player to get four consecutive pieces in a row, column, or diagonal wins.

## Project layout

```
connect-four/
├── Gemfile              # rspec + rubocop + rubocop-rspec
├── Rakefile             # default task = spec
├── lib/
│   ├── connect_four.rb            # CLI entry point
│   └── connect_four/
│       ├── board.rb               # board state + win detection
│       ├── game.rb                # game loop / turn handling
│       ├── player.rb              # value object for a player
│       └── player_setup.rb        # default players
└── spec/
    ├── spec_helper.rb
    └── connect_four/
        ├── board_spec.rb          # 16 examples
        ├── game_spec.rb           # 13 examples
        └── player_spec.rb         # 3 examples
```
