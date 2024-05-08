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
class ProfileQuestion < ApplicationRecord
  belongs_to :user

  validates :alcohol, :care_respon_value, :debt_issues, :drugs, :exercises, :has_care_respon, :has_disability, :has_dv, :internet, :manage_finances, :negative_impact, :smokes, :work_stress, presence: true
end
