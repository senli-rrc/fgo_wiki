class CreateServants < ActiveRecord::Migration[8.0]
  def change
    create_table :servants do |t|
      t.string :name
      t.string :original_name
      t.string :servant_type
      t.string :flag
      t.integer :collection_no
      t.integer :class_id
      t.integer :rarity
      t.integer :atk_max
      t.integer :hp_max
      t.string :face_url

      t.timestamps
    end
  end
end
