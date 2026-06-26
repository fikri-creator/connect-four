# frozen_string_literal: true

module ConnectFour
  # Represents a Connect Four player.
  class Player
    attr_reader :name, :piece

    def initialize(name:, piece:)
      @name = name
      @piece = piece
    end

    def to_s
      @name.to_s
    end
  end
end
