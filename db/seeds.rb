# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

User.where(email:'test@sheffield.ac.uk').first_or_create(password:'testtest', password_confirmation:'testtest')

# Array of hashes representing dummy data
companies = [
  {company_name: "Company A"},
  {company_name: "Company B"},
  {company_name: "Company C"},
  {company_name: "Company D"},
  {company_name: "Company E"},
  {company_name: "Company F"},
  {company_name: "Company G"},
  {company_name: "Company H"},
  {company_name: "Company I"},
  {company_name: "Company J"},
  {company_name: "Company K"},
  {company_name: "Company L"}
]

# Iterate over the array and create a new record for each hash
companies.each do |company|
  ClientsList.create(company)
  p
end
