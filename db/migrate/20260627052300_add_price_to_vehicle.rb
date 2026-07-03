class AddPriceToVehicle < ActiveRecord::Migration[8.1]
  def change
    add_column :vehicles, :priceUSD, :decimal
  end
end
