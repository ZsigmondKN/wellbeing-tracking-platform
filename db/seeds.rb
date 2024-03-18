# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)


User.where(email:'test@sheffield.ac.uk').first_or_create(password:'testtest', password_confirmation:'testtest')

# Array of hashes representing dummy data
companies = [
  {company_name: "Company A"},
  {company_name: "Company B"},
  {company_name: "Company C"}
]

# Iterate over the array and create a new record for each hash
companies.each do |company|
  ClientsList.create(company)
  p
end
