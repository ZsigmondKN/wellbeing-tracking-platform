# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  company_code           :string
#  current_sign_in_at     :datetime
#  current_sign_in_ip     :string
#  department             :string
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  last_sign_in_at        :datetime
#  last_sign_in_ip        :string
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  role                   :integer
#  sign_in_count          :integer          default(0), not null
#
# Indexes
#
#  index_users_on_email                 (email) UNIQUE
#  index_users_on_reset_password_token  (reset_password_token) UNIQUE
#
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
