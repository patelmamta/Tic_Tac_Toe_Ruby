class DiagonalWinningStrategy < WinningStrategy

  attr_accessor(:diagonal_count)

  def initialize
    @diagonal_count = {}
  end

  def check_winner(row, col, dimension, symbol)

    if row != col
      return
    end
    unless diagonal_count[symbol]
      diagonal_count[symbol] = 0
    end
    diagonal_count[symbol] = diagonal_count[symbol] + 1
    if diagonal_count[symbol] == dimension
      return true
    end
    false
  end
end