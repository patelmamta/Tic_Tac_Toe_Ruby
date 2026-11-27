# frozen_string_literal: true
# symbol in a single character size ex. 'X' and 'O' or others
class CharSymbol
  attr_accessor(:char)

  def initialize(char)
    @char = char
  end

end