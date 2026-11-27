# Define the project root
ROOT = File.expand_path('..', __dir__)

# Directories to load
DIRECTORIES = %w[
  enums
  models
  factories
  services
  strategies/bot_levels
  strategies/winning_strategies
].freeze

require_relative "../models/player"
require_relative "../strategies/winning_strategies/winning_strategy"

DIRECTORIES.each do |directory|
  path = File.join(ROOT, directory)

  Dir.glob(File.join(path, '**', '*.rb')).sort.each do |file|
    require file
  end
end