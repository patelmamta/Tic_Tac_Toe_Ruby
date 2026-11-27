class DifficultLevelStrategy

  def get_empty_cell(board)
    raise NotImplementedError, "#{self.class} must implement get_empty_cell method"
  end
end