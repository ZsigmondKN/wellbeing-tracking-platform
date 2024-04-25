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
FactoryBot.define do
  factory :question do
    profile_question { nil }
    answer { "MyString" }
    topic { "MyString" }
    content { "MyString" }
  end
end
