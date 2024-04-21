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