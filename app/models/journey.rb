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
class Journey < ApplicationRecord
end
