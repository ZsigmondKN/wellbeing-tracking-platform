# == Schema Information
#
# Table name: clients
#
#  id           :bigint           not null, primary key
#  company_code :string
#  company_name :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
FactoryBot.define do
    factory :client do
      company_code { 'test_code' }
      company_name { 'Test Company' }
      user # This line will create a User using the User factory
  
      # Add any other attributes that are required for a client
    end
  end
