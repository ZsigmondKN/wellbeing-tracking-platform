# == Schema Information
#
# Table name: journey_surveys
#
#  id           :bigint           not null, primary key
#  alcohol      :integer
#  confidence   :integer
#  exercise     :integer
#  financial    :integer
#  relationship :integer
#  stress       :integer
#  wellbeing    :integer
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  user_id      :integer
#
# Indexes
#
#  index_journey_surveys_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
FactoryBot.define do
  factory :journey_survey do
    confidence { 1 }
    wellbeing { 1 }
    relationship { 1 }
    financial { 1 }
    stress { 1 }
    alcohol { 1 }
    exercise { 1 }
  end
end
