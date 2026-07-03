# ApplicationRecord inherits from the activeRecord::Base and is what turns the ruby class into an active record model
# An instance of vehicle is a row in the database
# All db table names are pluralized versions of the model name
# find_by returns a single record, where returns a list
class Vehicle < ApplicationRecord
  belongs_to :company

  def jmd_price
    priceUSD * 155.0
  end
end
