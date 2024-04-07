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
#
class JourneySurvey < ApplicationRecord
end
