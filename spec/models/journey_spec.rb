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
require 'rails_helper'

RSpec.describe Journey, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
