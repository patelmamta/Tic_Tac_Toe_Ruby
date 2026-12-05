# frozen_string_literal: true

module TicTacToe
  # A single-character mark owned by a player, for example "X" or "O".
  class CharSymbol
    attr_reader :char

    def initialize(char)
      value = char.to_s.strip
      raise ArgumentError, "symbol must be exactly one character" unless value.length == 1

      @char = value.freeze
    end

    def ==(other)
      return char == other.char if other.is_a?(CharSymbol)

      char == other.to_s
    end
    alias eql? ==

    def hash
      char.hash
    end

    def to_s
      char
    end
  end
end
