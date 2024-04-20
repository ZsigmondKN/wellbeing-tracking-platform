class RenameUserIdColumnInWellbeingSurvey < ActiveRecord::Migration[7.0]
  def change
    rename_column :wellbeing_surveys, :userID, :user_id
  end
end
