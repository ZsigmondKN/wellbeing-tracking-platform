class AddForeignKeyToJourneys < ActiveRecord::Migration[7.0]
  def change
    add_foreign_key :journey_surveys, :users
  end
end
