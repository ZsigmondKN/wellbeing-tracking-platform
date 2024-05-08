# == Schema Information
#
# Table name: profile_questions
#
#  id                    :bigint           not null, primary key
#  alcohol               :integer
#  care_respon_value     :integer
#  debt_issues           :integer
#  disability_type       :string
#  drugs                 :integer
#  exercises             :integer
#  has_care_respon       :integer
#  has_disability        :integer
#  has_dv                :integer
#  health_support_needed :string
#  improvement           :string
#  internet              :integer
#  manage_finances       :integer
#  negative_impact       :integer
#  neurodiversity        :string
#  smokes                :integer
#  work_stress           :integer
#  created_at            :datetime         not null
#  updated_at            :datetime         not null
#  user_id               :bigint           not null
#
# Indexes
#
#  index_profile_questions_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
FactoryBot.define do
  factory :profile_question do
    user_id { 1 }
    has_care_respon { 1 }
    care_respon_value { 1 }
    has_dv { 1 }
    has_disability { 1 }
    neurodiversity { "MyString" }
    disability_type { "MyString" }
    health_support_needed { "MyString" }
    work_stress { 1 }
    negative_impact { 1 }
    improvement { "MyString" }
    manage_finances { 1 }
    debt_issues { 1 }
    smokes { 1 }
    exercises { 1 }
    alcohol { 1 }
    drugs { 1 }
    internet { 1 }
    created_at { Time.new(2022, 1, 1)}
  end
end
