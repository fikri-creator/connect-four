# frozen_string_literal: true

module ConnectFour
  # Represents the 6x7 Connect Four playing board.
  class Board
    ROWS = 6
    COLS = 7

    attr_reader :grid

    def initialize
      @grid = Array.new(ROWS) { Array.new(COLS) }
    end

    def valid_move?(column)
      return false unless column.between?(0, COLS - 1)

      !full_column?(column)
    end

    def drop_piece(column, piece)
      raise ArgumentError, 'column out of range' unless column.between?(0, COLS - 1)
      raise ArgumentError, 'column is full' if full_column?(column)

      row = next_open_row(column)
      @grid[row][column] = piece
    end

    def full?
      @grid.flatten.none?(nil)
    end

    def winner?
      %i[horizontal_winner vertical_winner diagonal_winner].each do |direction|
        result = send(direction)
        return result if result
      end
      nil
    end

    def display(io = $stdout)
      io.puts(render)
    end

    private

    def render
      rows = (0...ROWS).map do |row|
        (0...COLS).map { |col| symbol_for(@grid[row][col]) }.join(' | ')
      end
      rows.push((0...COLS).to_a.join('  ')).join("\n")
    end

    def symbol_for(value)
      case value
      when 'X' then "\u{1F534}"  # 🔴 red circle
      when 'O' then "\u{1F7E1}"  # 🟡 yellow circle
      else "\u{26AB}"            # ⚫ black circle (empty)
      end
    end

    def horizontal_winner
      (0...ROWS).each do |row|
        (0...(COLS - 3)).each do |col|
          line = (0..3).map { |i| @grid[row][col + i] }
          return line.first if line.uniq.length == 1 && !line.first.nil?
        end
      end
      nil
    end

    def vertical_winner
      (0...COLS).each do |col|
        (0...(ROWS - 3)).each do |row|
          line = (0..3).map { |i| @grid[row + i][col] }
          return line.first if line.uniq.length == 1 && !line.first.nil?
        end
      end
      nil
    end

    def diagonal_winner
      (0...(ROWS - 3)).each do |row|
        (0...(COLS - 3)).each do |col|
          down = (0..3).map { |i| @grid[row + i][col + i] }
          up = (0..3).map { |i| @grid[row + 3 - i][col + i] }
          return down.first if down.uniq.length == 1 && !down.first.nil?
          return up.first if up.uniq.length == 1 && !up.first.nil?
        end
      end
      nil
    end

    def full_column?(column)
      !@grid[0][column].nil?
    end

    def next_open_row(column)
      @grid.rindex { |row| row[column].nil? }
    end
  end
end
