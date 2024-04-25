# == Schema Information
#
# Table name: questions
#
#  id                  :bigint           not null, primary key
#  answer              :string
#  content             :string
#  topic               :string
#  created_at          :datetime         not null
#  updated_at          :datetime         not null
#  profile_question_id :bigint           not null
#
# Indexes
#
#  index_questions_on_profile_question_id  (profile_question_id)
#
# Foreign Keys
#
#  fk_rails_...  (profile_question_id => profile_questions.id)
#
class Question < ApplicationRecord
  belongs_to :profile_question, dependent: :destroy, optional: true

  enum topic: { Domestic_Violence: 0, Caring_Responsibility: 1, Health_Wellbeing_Disability: 2, Finance_and_Debt: 3, Lifestyle: 4, Internet_ccess: 5 }
end
