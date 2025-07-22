class Rarity < ApplicationRecord
  has_many :servants, foreign_key: "rarity"

  validates :stars, presence: true, uniqueness: true, numericality: { only_integer: true, greater_than: 0 }
end
