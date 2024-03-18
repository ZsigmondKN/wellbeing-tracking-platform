# == Schema Information
#
# Table name: journeys
#
#  id         :bigint           not null, primary key
#  answer     :integer
#  jType      :string
#  question   :text
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
FactoryBot.define do
  factory :journey do
    type { "" }
    question { "MyText" }
    answer { 1 }
  end
end
