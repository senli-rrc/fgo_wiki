class CreateServantTraits < ActiveRecord::Migration[8.0]
  def change
    create_table :servant_traits do |t|
      t.references :servant, null: false, foreign_key: true
      t.references :trait, null: false, foreign_key: true

      t.timestamps
    end
  end
end
