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
class JourneySurvey < ApplicationRecord
    belongs_to :user, optional: true
    validates :confidence, presence: true
end
