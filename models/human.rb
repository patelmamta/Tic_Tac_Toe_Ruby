class Human < Player
  attr_accessor(:email, :password)

  def initialize(name, char_symbol, email, password)
    super(name, char_symbol)
    @email = email
    @password = password
  end

  def make_move(board)
    human_service = HumanMoveService.new(self, board)
    human_service.move
  end


end