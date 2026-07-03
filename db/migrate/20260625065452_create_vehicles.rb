class CreateVehicles < ActiveRecord::Migration[8.1]
  def change
    create_table :vehicles do |t|
      t.integer :year
      t.string :make
      t.string :model
      t.integer :mpg
      t.string :colour
      t.float :length
      t.float :width
      t.float :height
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end
  end
end
