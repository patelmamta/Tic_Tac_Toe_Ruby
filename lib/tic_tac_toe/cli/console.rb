# frozen_string_literal: true

module TicTacToe
  # Thin wrapper around the terminal so the rest of the app can be tested.
  class Console
    def initialize(input: $stdin, output: $stdout)
      @input = input
      @output = output
    end

    def ask(prompt)
      @output.print(prompt)
      line = @input.gets
      raise EOFError, "input closed" if line.nil?

      line.chomp
    end

    def say(message)
      @output.puts(message)
    end
  end
end
