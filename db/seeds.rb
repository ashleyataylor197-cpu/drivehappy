# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

companies = [
  { "name"=>"Kingston Auto Sales", "country"=>"Jamaica", "address"=>"45 Constant Spring Road, Kingston", "contact_number"=>"876-555-1001", "email"=>"info@kingstonautos.com" },
  { "name"=>"Caribbean Motors Ltd", "country"=>"Jamaica", "address"=>"12 Half Way Tree Road, Kingston", "contact_number"=>"876-555-1002", "email"=>"sales@caribbeanmotors.com" },
  { "name"=>"Sunshine Auto Group", "country"=>"USA", "address"=>"1200 Biscayne Blvd, Miami, Florida", "contact_number"=>"305-555-1004", "email"=>"contact@sunshineauto.com" },
  { "name"=>"Liberty Vehicle Imports", "country"=>"USA", "address"=>"500 Madison Avenue, New York, New York", "contact_number"=>"212-555-1005", "email"=>"sales@libertyimports.com" },
  { "name"=>"Montego Bay Cars", "country"=>"Jamaica", "address"=>"22 Gloucester Avenue, Montego Bay", "contact_number"=>"876-555-1003", "email"=>"support@mobaycars.com" },
  { "name"=>"Sakura Motors Ltd.", "country"=>"Japan", "address"=>"2-8-1 Marunouchi, Chiyoda City, Tokyo 100-0005", "contact_number"=>"+81-3-1234-5678", "email"=>"info@sakuramotors.jp" }
]

company_records = {}

companies.each do |c|
  company_records[c["name"]] = Company.find_or_create_by!(
    name: c["name"],
    country: c["country"],
    address: c["address"],
    contact_number: c["contact_number"],
    email: c["email"]
  )
end

vehicles = [
  # Company 1 - Kingston Auto Sales
  { "year"=>2022, "make"=>"Toyota", "model"=>"Corolla", "mpg"=>35, "colour"=>"White", "length"=>182.3, "width"=>70.1, "height"=>56.5, "company_id"=>1 },
  { "year"=>2023, "make"=>"Honda", "model"=>"Civic", "mpg"=>36, "colour"=>"Black", "length"=>184.0, "width"=>70.9, "height"=>55.7, "company_id"=>1 },
  { "year"=>2021, "make"=>"Nissan", "model"=>"Sentra", "mpg"=>33, "colour"=>"Blue", "length"=>182.7, "width"=>71.5, "height"=>57.0, "company_id"=>1 },
  { "year"=>2020, "make"=>"Mazda", "model"=>"3", "mpg"=>31, "colour"=>"Red", "length"=>183.5, "width"=>70.7, "height"=>56.9, "company_id"=>1 },

  # Company 2 - Caribbean Motors Ltd
  { "year"=>2024, "make"=>"Ford", "model"=>"Escape", "mpg"=>30, "colour"=>"Silver", "length"=>180.5, "width"=>74.1, "height"=>66.1, "company_id"=>2 },
  { "year"=>2023, "make"=>"Chevrolet", "model"=>"Equinox", "mpg"=>29, "colour"=>"Gray", "length"=>183.1, "width"=>72.6, "height"=>65.4, "company_id"=>2 },
  { "year"=>2022, "make"=>"Jeep", "model"=>"Compass", "mpg"=>27, "colour"=>"Green", "length"=>173.4, "width"=>73.8, "height"=>64.8, "company_id"=>2 },
  { "year"=>2021, "make"=>"Tesla", "model"=>"Model Y", "mpg"=>120, "colour"=>"White", "length"=>187.0, "width"=>75.6, "height"=>63.9, "company_id"=>2 },

  # Company 3 - Sunshine Auto Group
  { "year"=>2023, "make"=>"BMW", "model"=>"X3", "mpg"=>28, "colour"=>"Black", "length"=>185.9, "width"=>74.7, "height"=>66.0, "company_id"=>3 },
  { "year"=>2022, "make"=>"Audi", "model"=>"Q5", "mpg"=>27, "colour"=>"Blue", "length"=>184.3, "width"=>74.5, "height"=>65.5, "company_id"=>3 },
  { "year"=>2024, "make"=>"Mercedes", "model"=>"GLC", "mpg"=>29, "colour"=>"Silver", "length"=>185.7, "width"=>74.4, "height"=>64.6, "company_id"=>3 },
  { "year"=>2021, "make"=>"Lexus", "model"=>"RX350", "mpg"=>24, "colour"=>"White", "length"=>192.5, "width"=>74.6, "height"=>67.7, "company_id"=>3 },

  # Company 4 - Liberty Vehicle Imports
  { "year"=>2022, "make"=>"Hyundai", "model"=>"Tucson", "mpg"=>33, "colour"=>"Red", "length"=>182.3, "width"=>73.4, "height"=>65.6, "company_id"=>4 },
  { "year"=>2023, "make"=>"Kia", "model"=>"Sportage", "mpg"=>31, "colour"=>"Blue", "length"=>183.5, "width"=>73.4, "height"=>65.4, "company_id"=>4 },
  { "year"=>2021, "make"=>"Subaru", "model"=>"Forester", "mpg"=>29, "colour"=>"Green", "length"=>182.1, "width"=>71.5, "height"=>68.1, "company_id"=>4 },
  { "year"=>2024, "make"=>"Volkswagen", "model"=>"Tiguan", "mpg"=>30, "colour"=>"Gray", "length"=>185.1, "width"=>72.4, "height"=>66.5, "company_id"=>4 },

  # Company 5 - Montego Bay Cars
  { "year"=>2023, "make"=>"Toyota", "model"=>"RAV4", "mpg"=>35, "colour"=>"White", "length"=>180.9, "width"=>73.0, "height"=>67.0, "company_id"=>5 },
  { "year"=>2022, "make"=>"Honda", "model"=>"CR-V", "mpg"=>34, "colour"=>"Black", "length"=>184.8, "width"=>73.5, "height"=>66.2, "company_id"=>5 },
  { "year"=>2024, "make"=>"Nissan", "model"=>"Rogue", "mpg"=>37, "colour"=>"Silver", "length"=>183.0, "width"=>72.4, "height"=>66.5, "company_id"=>5 },
  { "year"=>2021, "make"=>"Mitsubishi", "model"=>"Outlander", "mpg"=>30, "colour"=>"Red", "length"=>185.4, "width"=>73.3, "height"=>68.8, "company_id"=>5 },

  # Company 6 - Sakura Motors Ltd.
  { "year"=>2024, "make"=>"Toyota", "model"=>"Camry Hybrid", "mpg"=>52, "colour"=>"White", "length"=>192.1, "width"=>72.4, "height"=>56.9, "company_id"=>6 },
  { "year"=>2023, "make"=>"Honda", "model"=>"Accord", "mpg"=>48, "colour"=>"Black", "length"=>195.7, "width"=>73.3, "height"=>57.1, "company_id"=>6 },
  { "year"=>2022, "make"=>"Nissan", "model"=>"Altima", "mpg"=>45, "colour"=>"Silver", "length"=>192.9, "width"=>72.9, "height"=>56.7, "company_id"=>6 },
  { "year"=>2024, "make"=>"Mazda", "model"=>"CX-5", "mpg"=>40, "colour"=>"Red", "length"=>180.1, "width"=>72.6, "height"=>65.3, "company_id"=>6 }
]

vehicles.each do |v|
  Vehicle.find_or_create_by!(
    year: v["year"],
    make: v["make"],
    model: v["model"],
    mpg: v["mpg"],
    colour: v["colour"],
    length: v["length"],
    width: v["width"],
    height: v["height"],
    company_id: v["company_id"]
  )
end

vehicle_price = [
  { id: 1, price: 5000 },
  { id: 2, price: 3000 },
  { id: 3, price: 5600 },
  { id: 4, price: 6000 },
  { id: 5, price: 7800 },
  { id: 6, price: 20000 },
  { id: 7, price: 16000 },
  { id: 8, price: 12000 },
  { id: 9, price: 8530 },
  { id: 10, price: 20000 },
  { id: 11, price: 35000 },
  { id: 12, price: 95000 },
  { id: 13, price: 4320 },
  { id: 14, price: 11000 },
  { id: 15, price: 16980 },
  { id: 16, price: 9600 },
  { id: 17, price: 15000 },
  { id: 18, price: 20000 },
  { id: 19, price: 13500 },
  { id: 20, price: 7000 },
  { id: 21, price: 3500 },
  { id: 22, price: 7600 },
  { id: 23, price: 5020 },
  { id: 24, price: 6630 }
]

vehicle_price.each do |v|
  Vehicle.find(v[:id]).update(priceUSD: v[:price])
end
