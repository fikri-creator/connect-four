# frozen_string_literal: true

require_relative 'connect_four/board'
require_relative 'connect_four/game'
require_relative 'connect_four/player'
require_relative 'connect_four/player_setup'

module ConnectFour
  PIECES = { 'X' => "\u{1F534}", 'O' => "\u{1F7E1}" }.freeze
  EMPTY = "\u{26AB}"
end

# Run the game only when executed directly (e.g. `ruby lib/connect_four.rb`).
if $PROGRAM_NAME == __FILE__
  board = ConnectFour::Board.new
  players = ConnectFour::PlayerSetup.default_players
  game = ConnectFour::Game.new(board: board, players: players)

  puts 'Welcome to Connect Four!'
  puts "Pieces: X = #{ConnectFour::PIECES['X']}, O = #{ConnectFour::PIECES['O']}, empty = #{ConnectFour::EMPTY}"
  puts
  game.play
end
