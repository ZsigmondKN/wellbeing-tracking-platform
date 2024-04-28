class AddUserIdToJourneySurvey < ActiveRecord::Migration[7.0]
  def change
    add_column :journey_surveys, :user_id, :integer
    add_index :journey_surveys, :user_id
  end
end
