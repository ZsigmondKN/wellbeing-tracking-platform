class CreateWellbeingSurvey < ActiveRecord::Migration[7.0]
  def change
    create_table :wellbeing_surveys do |t|
      t.integer :surveyID
      t.integer :userID
      t.integer :optimism
      t.integer :useful
      t.integer :relaxed
      t.integer :problems
      t.integer :thinking
      t.integer :closeness
      t.integer :decisiveness
      t.timestamps
    end

    add_index :wellbeing_surveys, :optimism
    add_index :wellbeing_surveys, :useful
    add_index :wellbeing_surveys, :relaxed
    add_index :wellbeing_surveys, :problems
    add_index :wellbeing_surveys, :thinking
    add_index :wellbeing_surveys, :closeness
    add_index :wellbeing_surveys, :decisiveness


  end
end
