# frozen_string_literal: true

require 'connect_four/player'

RSpec.describe ConnectFour::Player do
  subject(:player) { described_class.new(name: 'Alice', piece: 'X') }

  describe '#initialize' do
    it 'stores the player name' do
      expect(player.name).to eq('Alice')
    end

    it 'stores the piece marker' do
      expect(player.piece).to eq('X')
    end
  end

  describe '#to_s' do
    it 'returns the player name as a string' do
      expect(player.to_s).to eq('Alice')
    end
  end
end
