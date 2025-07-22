class CreateServantClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :servant_classes do |t|
      t.string :name

      t.timestamps
    end
  end
end
