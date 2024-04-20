class AddForeignKeyToWellbeingSurveys < ActiveRecord::Migration[7.0]
  def change
    add_foreign_key :wellbeing_surveys, :users, column: :user_id
  end
end
