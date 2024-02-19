# == Schema Information
#
# Table name: users
#
#  id         :bigint           not null, primary key
#  password   :string
#  username   :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
FactoryBot.define do
  factory :user do
    username { "MyString" }
    password { "MyString" }
  end
end
