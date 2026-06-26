# frozen_string_literal: true

require 'connect_four/board'

RSpec.describe ConnectFour::Board do
  subject(:board) { described_class.new }

  describe '#initialize' do
    it 'creates a 6-row by 7-column grid filled with nil' do
      expect(board.grid.size).to eq(6)
      expect(board.grid.first.size).to eq(7)
      expect(board.grid.flatten).to all(be_nil)
    end
  end

  describe '#valid_move?' do
    it 'returns true when the column is in range and not full' do
      expect(board.valid_move?(0)).to be(true)
      expect(board.valid_move?(6)).to be(true)
    end

    it 'returns false when the column index is out of range' do
      expect(board.valid_move?(-1)).to be(false)
      expect(board.valid_move?(7)).to be(false)
    end

    it 'returns false when the column is full' do
      6.times { board.drop_piece(0, 'X') }
      expect(board.valid_move?(0)).to be(false)
    end
  end

  describe '#drop_piece' do
    it 'drops a piece to the bottom row of an empty column' do
      board.drop_piece(3, 'X')
      expect(board.grid[5][3]).to eq('X')
    end

    it 'stacks pieces on top of each other' do
      board.drop_piece(0, 'X')
      board.drop_piece(0, 'O')
      expect(board.grid[5][0]).to eq('X')
      expect(board.grid[4][0]).to eq('O')
    end

    it 'raises an error when the column is out of range' do
      expect { board.drop_piece(7, 'X') }.to raise_error(ArgumentError)
    end

    it 'raises an error when the column is full' do
      6.times { board.drop_piece(0, 'X') }
      expect { board.drop_piece(0, 'X') }.to raise_error(ArgumentError)
    end
  end

  describe '#full?' do
    it 'returns false on a fresh board' do
      expect(board).not_to be_full
    end

    it 'returns true when every cell is filled' do
      6.times do |row|
        7.times { |col| board.instance_variable_get(:@grid)[row][col] = 'X' }
      end
      expect(board).to be_full
    end
  end

  describe '#winner?' do
    it 'returns nil when there is no winner' do
      expect(board.winner?).to be_nil
    end

    it 'detects four in a row horizontally on the bottom row' do
      4.times { |i| board.drop_piece(i, 'X') }
      expect(board.winner?).to eq('X')
    end

    it 'detects four in a column vertically' do
      4.times { board.drop_piece(0, 'O') }
      expect(board.winner?).to eq('O')
    end

    it 'detects a downward diagonal' do
      [
        [0, 'X'],
        [1, 'O'], [1, 'X'],
        [2, 'O'], [2, 'O'], [2, 'X'],
        [3, 'X'], [3, 'X'], [3, 'O'], [3, 'X']
      ].each { |col, p| board.drop_piece(col, p) }
      expect(board.winner?).to eq('X')
    end

    it 'detects an upward diagonal' do
      [
        [0, 'X'],
        [1, 'O'], [1, 'X'],
        [2, 'O'], [2, 'O'], [2, 'X'],
        [3, 'O'], [3, 'X'], [3, 'O'], [3, 'X']
      ].each { |col, p| board.drop_piece(col, p) }
      expect(board.winner?).to eq('X')
    end

    it 'does not falsely detect four with gaps' do
      board.drop_piece(0, 'X')
      board.drop_piece(1, 'X')
      board.drop_piece(2, 'X')
      board.drop_piece(4, 'X')
      expect(board.winner?).to be_nil
    end
  end
end
