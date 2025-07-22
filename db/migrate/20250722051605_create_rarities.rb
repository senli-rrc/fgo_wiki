class CreateRarities < ActiveRecord::Migration[8.0]
  def change
    create_table :rarities do |t|
      t.integer :stars

      t.timestamps
    end
  end
end
