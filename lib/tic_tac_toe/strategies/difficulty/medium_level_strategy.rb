# frozen_string_literal: true

module TicTacToe
  # Wins immediately when possible, blocks an opponent's win, then prefers the center.
  class MediumLevelStrategy < DifficultyStrategy
    def initialize(win_checker)
      raise ArgumentError, "win_checker is required" unless win_checker

      super
    end

    def choose_move(board, symbol)
      winning_move(board, symbol) ||
        blocking_move(board, symbol) ||
        center_move(board) ||
        first_empty_move(board)
    end

    private

    def winning_move(board, symbol)
      find_winning_move(board, symbol)
    end

    def blocking_move(board, symbol)
      opponent_symbols(board, symbol).each do |opponent|
        move = find_winning_move(board, opponent)
        return move if move
      end
      nil
    end

    def find_winning_move(board, symbol)
      board.empty_cells.each do |cell|
        board.place(cell.row, cell.col, symbol)
        won = win_checker.winner?(board, symbol)
        board.clear(cell.row, cell.col)
        return [cell.row, cell.col] if won
      end
      nil
    end

    def center_move(board)
      cell = board.cell_at(board.dimension / 2, board.dimension / 2)
      cell && cell.empty? ? [cell.row, cell.col] : nil
    end
  end
end
