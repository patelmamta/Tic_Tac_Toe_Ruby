class Player
  attr_accessor(:name, :char_symbol)


  def initialize(name, char_symbol)
    @name = name
    @char_symbol = char_symbol
  end

  def make_move(board)
    raise NotImplementedError "#{self.class} must implement mova_move method"
  end
end