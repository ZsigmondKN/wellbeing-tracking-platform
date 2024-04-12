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
require 'rails_helper'

RSpec.describe JourneySurvey, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
