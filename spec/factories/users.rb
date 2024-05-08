FactoryBot.define do
  factory :user do
    email { Faker::Internet.email }
    password { 'password' }
    password_confirmation { 'password' }
    role { :user }
    company_code { 'test_code' }
    department { 'test_department' }
    sign_in_count { 0 }
    current_sign_in_at { Time.now }
    last_sign_in_at { Time.now }
    current_sign_in_ip { '127.0.0.1' }
    last_sign_in_ip { '127.0.0.1' }

    trait :admin do
      role { :admin }
    end
  end
end
