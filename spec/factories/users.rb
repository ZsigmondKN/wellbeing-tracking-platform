# == Schema Information
#
# Table name: users
#
#  id              :bigint           not null, primary key
#  company_code    :string
#  department      :string
#  email           :string
#  password_digest :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
FactoryBot.define do
  factory :user do
    email { "MyString" }
    password_digest { "MyString" }
    company_code { "MyString" }
    department { "MyString" }
  end
end
