class Trait < ApplicationRecord
  has_many :servant_traits
  has_many :servants, through: :servant_traits

  validates :name, presence: true, uniqueness: true
end
