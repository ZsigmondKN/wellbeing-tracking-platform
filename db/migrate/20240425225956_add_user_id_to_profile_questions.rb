class AddUserIdToProfileQuestions < ActiveRecord::Migration[7.0]
  def change
    add_reference :profile_questions, :user, null: false, foreign_key: true
  end
end
