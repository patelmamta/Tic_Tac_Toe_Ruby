# frozen_string_literal: true

module TicTacToe
  class EasyLevelStrategy < DifficultyStrategy
    def choose_move(board, _symbol)
      first_empty_move(board)
    end
  end
end
