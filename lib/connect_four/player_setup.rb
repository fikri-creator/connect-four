# frozen_string_literal: true

require_relative 'player'

module ConnectFour
  # Builds the two default players for a new game.
  module PlayerSetup
    DEFAULT_NAMES = %w[Player1 Player2].freeze

    module_function

    def default_players
      [
        Player.new(name: DEFAULT_NAMES[0], piece: 'X'),
        Player.new(name: DEFAULT_NAMES[1], piece: 'O')
      ]
    end
  end
end
