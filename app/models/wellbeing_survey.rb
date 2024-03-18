# == Schema Information
#
# Table name: wellbeing_surveys
#
#  id           :bigint           not null, primary key
#  closeness    :integer
#  decisiveness :integer
#  optimism     :integer
#  problems     :integer
#  relaxed      :integer
#  surveyID     :integer
#  thinking     :integer
#  useful       :integer
#  userID       :integer
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
# Indexes
#
#  index_wellbeing_surveys_on_closeness     (closeness)
#  index_wellbeing_surveys_on_decisiveness  (decisiveness)
#  index_wellbeing_surveys_on_optimism      (optimism)
#  index_wellbeing_surveys_on_problems      (problems)
#  index_wellbeing_surveys_on_relaxed       (relaxed)
#  index_wellbeing_surveys_on_thinking      (thinking)
#  index_wellbeing_surveys_on_useful        (useful)
#
class WellbeingSurvey < ApplicationRecord

    validates :optimism, inclusion: { in: 1..5 }
    validates :useful, inclusion: { in: 1..5 }
    validates :relaxed, inclusion: { in: 1..5 }
    validates :problems, inclusion: { in: 1..5 }
    validates :thinking, inclusion: { in: 1..5 }
    validates :closeness, inclusion: { in: 1..5 }
    validates :decisiveness, inclusion: { in: 1..5 }

    validates_presence_of :optimism, :useful, :relaxed, :problems, :thinking, :closeness, :decisiveness
    
  end
