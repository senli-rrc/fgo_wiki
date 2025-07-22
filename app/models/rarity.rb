class Rarity < ApplicationRecord
  has_many :servants, foreign_key: "rarity"

  validates :stars, presence: true, uniqueness: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
