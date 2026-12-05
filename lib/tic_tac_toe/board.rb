# frozen_string_literal: true

module TicTacToe
  # Owns the grid of cells and every operation on it.
  class Board
    attr_reader :dimension, :cells

    def initialize(dimension)
      unless dimension.is_a?(Integer) && dimension >= 3
        raise ArgumentError, "dimension must be an integer of at least 3"
      end

      @dimension = dimension
      @cells = Array.new(dimension) do |row|
        Array.new(dimension) { |col| Cell.new(row, col) }
      end
    end

    def rows
      cells
    end

    def cell_at(row, col)
      return nil unless valid_position?(row, col)

      cells[row][col]
    end

    def valid_position?(row, col)
      row.is_a?(Integer) && col.is_a?(Integer) &&
        row.between?(0, dimension - 1) && col.between?(0, dimension - 1)
    end

    def empty?(row, col)
      cell = cell_at(row, col)
      !cell.nil? && cell.empty?
    end

    def valid_move?(row, col)
      valid_position?(row, col) && empty?(row, col)
    end

    def place(row, col, symbol)
      return false unless valid_move?(row, col)

      cells[row][col].mark(symbol)
      true
    end

    def clear(row, col)
      return false unless valid_position?(row, col)

      cells[row][col].clear
      true
    end

    def full?
      cells.all? { |row| row.all?(&:filled?) }
    end

    def empty_cells
      cells.flatten.select(&:empty?)
    end

    def each_cell(&block)
      return enum_for(:each_cell) unless block

      cells.each { |row| row.each(&block) }
    end

    def symbols
      cells.flatten.map(&:symbol).compact.uniq
    end

    def to_s
      separator = Array.new(dimension, "---").join("+")
      rows.map { |row| row.map { |cell| " #{cell} " }.join("|") }.join("\n#{separator}\n")
    end
  end
end
