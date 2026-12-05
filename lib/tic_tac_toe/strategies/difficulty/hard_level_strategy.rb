# frozen_string_literal: true

module TicTacToe
  # Plays perfectly on a 3x3 board using minimax, and falls back to medium
  # heuristics on larger boards.
  class HardLevelStrategy < MediumLevelStrategy
    def choose_move(board, symbol)
      return super unless board.dimension == 3

      opponent = opponent_symbols(board, symbol).first
      return super unless opponent

      scored_cells = board.empty_cells.map do |cell|
        board.place(cell.row, cell.col, symbol)
        score = minimax(board, symbol, opponent, false)
        board.clear(cell.row, cell.col)
        [score, cell]
      end

      _score, best_cell = scored_cells.max_by(&:first)
      best_cell ? [best_cell.row, best_cell.col] : super
    end

    private

    def minimax(board, ai_symbol, opponent_symbol, maximizing)
      return 10 if win_checker.winner?(board, ai_symbol)
      return -10 if win_checker.winner?(board, opponent_symbol)
      return 0 if board.full?

      current_symbol = maximizing ? ai_symbol : opponent_symbol
      scores = board.empty_cells.map do |cell|
        board.place(cell.row, cell.col, current_symbol)
        score = minimax(board, ai_symbol, opponent_symbol, !maximizing)
        board.clear(cell.row, cell.col)
        score
      end

      maximizing ? scores.max : scores.min
    end
  end
end
