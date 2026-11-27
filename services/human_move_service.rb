class HumanMoveService
  attr_accessor(:board, :player)

  def initialize(player, board)
    @player = player
    @board = board
  end

  def move
    puts 'Enter cell row: '
    row = gets.chomp.to_i
    puts 'Enter cell column: '
    col = gets.chomp.to_i
    if validate_cell(row, col, board)
      cell = board.cells[row][col]
      cell.cell_state = CellState::FILLED
      cell.char_symbol = player.char_symbol
      move = Move.new(player, cell)
      return move
    end
    nill
  end

  private

  def validate_cell(row, col, board)
    if row >= board.dimension|| col >= board.dimension
      return false
    end
    if board.cells[row][col] == CellState::FILLED
      return false
    end
    true
  end
end