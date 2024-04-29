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
require 'rails_helper'

RSpec.describe WellbeingSurvey, type: :model do
  subject { build(:wellbeing_survey) }

  it { should validate_presence_of(:optimism) }
  it { should validate_presence_of(:useful) }
  it { should validate_presence_of(:relaxed) }
  it { should validate_presence_of(:problems) }
  it { should validate_presence_of(:thinking) }
  it { should validate_presence_of(:closeness) }
  it { should validate_presence_of(:decisiveness) }

  it { should validate_inclusion_of(:optimism).in_range(1..5) }
  it { should validate_inclusion_of(:useful).in_range(1..5) }
  it { should validate_inclusion_of(:relaxed).in_range(1..5) }
  it { should validate_inclusion_of(:problems).in_range(1..5) }
  it { should validate_inclusion_of(:thinking).in_range(1..5) }
  it { should validate_inclusion_of(:closeness).in_range(1..5) }
  it { should validate_inclusion_of(:decisiveness).in_range(1..5) }
end
