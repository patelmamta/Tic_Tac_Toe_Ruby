class AntiDiagonalWinningStrategy < WinningStrategy
  attr_accessor(:anti_diagonal_count)

  def initialize
    @anti_diagonal_count = {}
  end

  def check_winner(row, col, dimension, symbol)
    unless (row == dimension - 1 && col == 0) || (row == col && row == (dimension / 2) ) || (row == 0 && col == dimension - 1)
       return false
    end

    unless anti_diagonal_count[symbol]
      anti_diagonal_count[symbol] = 0
    end
    anti_diagonal_count[symbol] = anti_diagonal_count[symbol] + 1
    if anti_diagonal_count[symbol] == dimension
      return true
    end
    false
  end
end