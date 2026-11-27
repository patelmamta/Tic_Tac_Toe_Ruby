class DisplayGameService
  def self.display_game(game)
    board = game.board

    board.cells.each do |inner_cells|
      inner_cells.each do |cell|
        if cell.cell_state == CellState::EMPTY
          print " | | "
        else
          print " |#{cell.char_symbol.char}| "
        end
      end
      puts "\n"
    end
  end
end