class CreateQuestions < ActiveRecord::Migration[7.0]
  def change
    create_table :questions do |t|
      t.references :profile_question, null: false, foreign_key: true
      t.string :answer
      t.string :topic
      t.string :content

      t.timestamps
    end
  end
end
