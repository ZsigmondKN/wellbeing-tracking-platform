class RemoveSurveyIdFromWellebeingSurvey < ActiveRecord::Migration[7.0]
  def change
    remove_column :wellbeing_surveys, :surveyID, :integer
  end
end
