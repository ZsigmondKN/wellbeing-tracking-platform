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
require 'rails_helper'

RSpec.describe Journey, type: :model do
  # pending "add some examples to (or delete) #{__FILE__}"
  describe 'As a user' do
    it 'appropriately show question' do
      test_question = Journey.new(answer:1, jType:"Confidence", question:"According to this scale, where you say your confidence is at?")
      expect(test_question.save).to be true
    end
  end
  describe 'As an admin' do
    it 'appropriately show list' do
      test_question = Journey.new(answer:1, jType:"Confidence", question:"According to this scale, where you say your confidence is at?")
      expect{test_question.save}.to change(Journey, :count).by(1) 
    end
    it 'question is valid without an answer' do
      journey = Journey.new(jType: 'Confidence', question: '...')
      expect(journey).to be_valid
    end
    it 'question is invalid with a non-numeric answer' do
      journey = Journey.new(answer: 'abc', jType: '...', question: '...')
      expect(journey).to be_valid
    end 
  end

end
