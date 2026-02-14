require_relative "card"

class Deck
  SUITS = %w[Hearts Diamonds Clubs Spades]

  def initialize
    @cards = build_deck.shuffle
  end

  def deal
    half = @cards.length / 2
    [@cards.take(half), @cards.drop(half)]
  end

  private

  def build_deck
    SUITS.product(Card::VALUES.keys).map do |suit, rank|
      Card.new(rank, suit)
    end
  end
end