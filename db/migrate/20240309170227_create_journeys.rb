class CreateJourneys < ActiveRecord::Migration[7.0]
  def change
    create_table :journeys do |t|
      t.string :type
      t.text :question
      t.integer :answer

      t.timestamps
    end
  end
end
