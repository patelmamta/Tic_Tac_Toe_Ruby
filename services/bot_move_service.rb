class BotMoveService
  attr_accessor(:board, :player)

  def initialize(player, board)
    @board = board
    @player = player
  end

  def move
    cell = player.difficulty_level_strategy.get_empty_cell(board)
    if cell.nil?
      return nil
    end
    cell.cell_state = CellState::FILLED
    cell.char_symbol = player.char_symbol
    move = Move.new(player, cell)
    move
  end
end