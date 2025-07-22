class Servant < ApplicationRecord
  belongs_to :servant_class, class_name: "ServantClass", foreign_key: "class_id"
  belongs_to :servant_rarity, class_name: "Rarity", foreign_key: "rarity"
  has_many :servant_traits
  has_many :traits, through: :servant_traits

  validates :name, presence: true
  validates :collection_no, presence: true, uniqueness: true
  validates :atk_max, numericality: { greater_than: 0 }
  validates :hp_max, numericality: { greater_than: 0 }
end
