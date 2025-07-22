class ServantTrait < ApplicationRecord
  belongs_to :servant
  belongs_to :trait

  validates :servant_id, uniqueness: { scope: :trait_id }
end
