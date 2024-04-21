# spec/factories/wellbeing_surveys.rb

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