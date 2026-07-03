class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.string :name
      t.string :country
      t.string :address
      t.string :contact_number
      t.string :email

      t.timestamps
    end
  end
end
