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
#  user_id    :integer
#
# Indexes
#
#  index_journeys_on_user_id  (user_id)
#
FactoryBot.define do
  factory :journey do
    type { "" }
    question { "MyText" }
    answer { 1 }
  end
end
