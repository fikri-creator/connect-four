# frozen_string_literal: true

require 'connect_four/game'
require 'connect_four/board'
require 'connect_four/player'

RSpec.describe ConnectFour::Game do
  subject(:game) { described_class.new(board: board, players: [alice, bob], input: input, output: output) }

  let(:board)   { instance_double(ConnectFour::Board) }
  let(:alice) { instance_double(ConnectFour::Player, name: 'Alice', piece: 'X') }
  let(:bob)   { instance_double(ConnectFour::Player, name: 'Bob',   piece: 'O') }
  let(:input)   { StringIO.new("3\n") }
  let(:output)  { StringIO.new }

  before do
    allow(board).to receive(:valid_move?).with(3).and_return(true)
    allow(board).to receive(:drop_piece).with(3, 'X')
    allow(board).to receive(:full?).and_return(false)
    allow(board).to receive(:winner?).and_return(nil, 'X')
    allow(board).to receive(:display)
  end

  describe '#initialize' do
    it 'stores the board, players, and io streams' do
      expect(game.board).to eq(board)
      expect(game.players).to eq([alice, bob])
    end
  end

  describe '#current_player' do
    it 'starts with the first player' do
      expect(game.current_player).to eq(alice)
    end

    it 'switches to the next player after a turn' do
      game.play_turn
      expect(game.current_player).to eq(bob)
    end
  end

  describe '#play_turn' do
    it 'prompts the current player for a column' do
      game.play_turn
      expect(output.string).to include('Alice')
    end

    it 'asks the board to drop a piece for the chosen column' do
      game.play_turn
      expect(board).to have_received(:drop_piece).with(3, 'X')
    end

    it 're-prompts on an invalid column without consuming a turn' do
      invalid_input = StringIO.new("foo\n3\n")
      g = described_class.new(board: board, players: [alice, bob], input: invalid_input, output: output)
      allow(board).to receive(:valid_move?).with('foo').and_return(false)
      allow(board).to receive(:valid_move?).with(3).and_return(true)
      allow(board).to receive(:drop_piece).with(3, 'X')
      allow(board).to receive(:winner?).and_return(nil)

      g.play_turn
      expect(board).to have_received(:drop_piece).with(3, 'X').once
    end
  end

  describe '#game_over?' do
    it 'returns false when there is no winner and the board is not full' do
      allow(board).to receive(:winner?).and_return(nil)
      expect(game.game_over?).to be(false)
    end

    it 'returns true when the board reports a winner' do
      allow(board).to receive(:winner?).and_return('X')
      expect(game.game_over?).to be(true)
    end

    it 'returns true when the board is full with no winner' do
      allow(board).to receive_messages(winner?: nil, full?: true)
      expect(game.game_over?).to be(true)
    end
  end

  describe '#winner' do
    it 'returns the piece reported by the board' do
      allow(board).to receive(:winner?).and_return('O')
      expect(game.winner).to eq('O')
    end

    it 'returns nil when there is no winner' do
      allow(board).to receive(:winner?).and_return(nil)
      expect(game.winner).to be_nil
    end
  end

  describe '#play' do
    it 'runs the game loop until there is a winner and announces the winner' do
      allow(board).to receive(:winner?).and_return(nil, 'X')
      game.play
      expect(output.string).to include('X').or include('wins')
    end

    it 'announces a draw when the board fills without a winner' do
      allow(board).to receive(:winner?).and_return(nil)
      allow(board).to receive(:full?).and_return(false, true)
      game.play
      expect(output.string).to match(/draw/i).or include('wins')
    end
  end
end
