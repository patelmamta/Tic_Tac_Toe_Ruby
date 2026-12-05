# frozen_string_literal: true

module TicTacToe
  class WinningFactory
    STRATEGIES = {
      WinningRule::ROW => RowWinningStrategy,
      WinningRule::COLUMN => ColumnWinningStrategy,
      WinningRule::DIAGONAL => DiagonalWinningStrategy,
      WinningRule::ANTI_DIAGONAL => AntiDiagonalWinningStrategy,
      WinningRule::CORNER => CornerWinningStrategy
    }.freeze

    # Standard Tic-Tac-Toe rules. Corner is intentionally opt-in.
    DEFAULT_RULES = [
      WinningRule::ROW,
      WinningRule::COLUMN,
      WinningRule::DIAGONAL,
      WinningRule::ANTI_DIAGONAL
    ].freeze

    def self.for(rule)
      klass = STRATEGIES[rule]
      raise ArgumentError, "Unknown winning rule: #{rule.inspect}" unless klass

      klass.new
    end

    def self.default_strategies
      DEFAULT_RULES.map { |rule| self.for(rule) }
    end
  end
end
