FactoryBot.define do
    factory :client do
      company_code { 'test_code' }
      company_name { 'Test Company' }
      user # This line will create a User using the User factory
  
      # Add any other attributes that are required for a client
    end
  end