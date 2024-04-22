# spec/factories/users.rb

FactoryBot.define do
    factory :user do
      email { Faker::Internet.email }
      password { 'password' }
      password_confirmation { 'password' }
      role { :user }
  
      trait :admin do
        role { :admin }
      end
    end
  end