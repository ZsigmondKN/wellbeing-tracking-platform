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
#  thinking     :integer
#  useful       :integer
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  user_id      :integer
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
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#

FactoryBot.define do
    factory :wellbeing_survey do
      optimism { 3 }
      useful { 3 }
      relaxed { 3 }
      problems { 3 }
      thinking { 3 }
      closeness { 3 }
      decisiveness { 3 }
    end
  end
