# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

WellbeingSurvey.delete_all
JourneySurvey.delete_all
User.delete_all

User.connection.execute('ALTER SEQUENCE users_id_seq RESTART WITH 1')

User.create!(email: "manager@sheffield.ac.uk", company_code: "1", department: "Manager", role: "manager", password: 'manager123', password_confirmation: 'manager123')
User.create!(email: "manager2@sheffield.ac.uk", company_code: "2", department: "Manager", role: "manager", password: 'manager123', password_confirmation: 'manager123')
User.create!(email: "admin@sheffield.ac.uk", company_code: "1", department: "Admin", role: "admin", password: 'admin123', password_confirmation: 'admin123')
User.create!(email: "user@sheffield.ac.uk", company_code: "2", department: "HR", role: "user", password: 'user123', password_confirmation: 'user123')
User.create!(email: "testing1@sheffield.ac.uk", company_code: "1", department: "IT", role: "user", password: 'testing1', password_confirmation: 'testing1')
User.create!(email: "testing2@sheffield.ac.uk", company_code: "1", department: "Marketing", role: "user", password: 'testing2', password_confirmation: 'testing2')

WellbeingSurvey.create!(user_id: 4, optimism: 5, useful: 3, relaxed: 4, problems: 5, thinking: 1, closeness: 2, decisiveness: 1)
WellbeingSurvey.create!(user_id: 4, optimism: 3, useful: 4, relaxed: 2, problems: 2, thinking: 4, closeness: 5, decisiveness: 3)
WellbeingSurvey.create!(user_id: 4, optimism: 2, useful: 3, relaxed: 1, problems: 4, thinking: 2, closeness: 3, decisiveness: 2)
WellbeingSurvey.create!(user_id: 4, optimism: 4, useful: 5, relaxed: 3, problems: 1, thinking: 5, closeness: 4, decisiveness: 5)
WellbeingSurvey.create!(user_id: 4, optimism: 1, useful: 2, relaxed: 1, problems: 5, thinking: 1, closeness: 1, decisiveness: 2)
WellbeingSurvey.create!(user_id: 4, optimism: 3, useful: 4, relaxed: 5, problems: 2, thinking: 4, closeness: 3, decisiveness: 4)
WellbeingSurvey.create!(user_id: 4, optimism: 3, useful: 4, relaxed: 5, problems: 2, thinking: 1, closeness: 3, decisiveness: 4)

JourneySurvey.create!(user_id: 4, alcohol: 1, confidence: 2, exercise: 3, financial: 4, relationship: 5, stress: 1, wellbeing: 2)
JourneySurvey.create!(user_id: 4, alcohol: 2, confidence: 3, exercise: 4, financial: 2, relationship: 5, stress: 1, wellbeing: 3)
JourneySurvey.create!(user_id: 4, alcohol: 3, confidence: 4, exercise: 2, financial: 5, relationship: 3, stress: 2, wellbeing: 4)
JourneySurvey.create!(user_id: 4, alcohol: 1, confidence: 2, exercise: 5, financial: 3, relationship: 4, stress: 3, wellbeing: 2)
JourneySurvey.create!(user_id: 4, alcohol: 4, confidence: 5, exercise: 3, financial: 1, relationship: 2, stress: 4, wellbeing: 5)
JourneySurvey.create!(user_id: 4, alcohol: 2, confidence: 3, exercise: 1, financial: 4, relationship: 5, stress: 5, wellbeing: 1)




# Array of hashes representing dummy data
companies = [
  {company_name: "Company A", company_code: "1"},
  {company_name: "Company B", company_code: "2"},
  {company_name: "Company C", company_code: "3"}
]

# Iterate over the array and create a new record for each hash
companies.each do |company|
  Client.create(company)
end


