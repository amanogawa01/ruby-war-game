class Player
  attr_reader :name, :hand

  def initialize(name, cards)
    @name = name
    @hand = cards
  end

  def draw
    @hand.shift
  end

  def add_cards(cards)
    @hand.concat(cards)
  end

  def has_cards?
    !@hand.empty?
  end

  def card_count
    @hand.length
  end
end
