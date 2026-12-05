# frozen_string_literal: true

module TicTacToe
  # Base class for bot difficulty strategies.
  class DifficultyStrategy
    def initialize(win_checker = nil)
      @win_checker = win_checker
    end

    def choose_move(_board, _symbol)
      raise NotImplementedError, "#{self.class} must implement #choose_move"
    end

    protected

    attr_reader :win_checker

    def opponent_symbols(board, symbol)
      board.symbols.reject { |candidate| candidate == symbol }
    end

    def first_empty_move(board)
      cell = board.empty_cells.first
      cell && [cell.row, cell.col]
    end
  end
end
