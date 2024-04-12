class CreateJourneySurveys < ActiveRecord::Migration[7.0]
  def change
    create_table :journey_surveys do |t|
      t.integer :confidence
      t.integer :wellbeing
      t.integer :relationship
      t.integer :financial
      t.integer :stress
      t.integer :alcohol
      t.integer :exercise

      t.timestamps
    end
  end
end
