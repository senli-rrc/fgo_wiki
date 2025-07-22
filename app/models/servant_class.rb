class ServantClass < ApplicationRecord
  has_many :servants, foreign_key: "class_id"

  validates :name, presence: true, uniqueness: true
end
