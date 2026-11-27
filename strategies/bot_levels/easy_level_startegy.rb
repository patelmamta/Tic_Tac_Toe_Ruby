class EasyLevelStrategy < DifficultLevelStrategy

  def get_empty_cell(board)
    cell = nil
    for i in 0...board.dimension
      for j in 0...board.dimension
        cell = board.cells[i][j]
        if cell.cell_state == CellState::EMPTY
          return cell
        end
      end
    end
    cell
  end

end