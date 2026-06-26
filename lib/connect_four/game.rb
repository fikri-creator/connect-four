# frozen_string_literal: true

require_relative 'board'
require_relative 'player'

module ConnectFour
  # Drives the Connect Four game loop, alternating between two players.
  class Game
    attr_reader :board, :players

    def initialize(board:, players:, input: $stdin, output: $stdout)
      @board = board
      @players = players
      @input = input
      @output = output
      @current_index = 0
    end

    def current_player
      @players[@current_index]
    end

    def play_turn
      column = prompt_for_column
      board.drop_piece(column, current_player.piece)
      board.display(@output)
      @current_index = (@current_index + 1) % @players.size
    end

    def game_over?
      !board.winner?.nil? || board.full?
    end

    def winner
      board.winner?
    end

    def play
      play_turn until game_over?
      announce_result
    end

    private

    def prompt_for_column
      loop do
        @output.puts("#{current_player.name}, choose a column (0-6):")
        raw = @input.gets&.chomp
        column = begin
          Integer(raw, 10)
        rescue StandardError
          nil
        end
        return column if column && board.valid_move?(column)

        @output.puts('Invalid move, try again.')
      end
    end

    def announce_result
      if winner
        @output.puts("Player #{winner} wins!")
      else
        @output.puts("It's a draw!")
      end
    end
  end
end
