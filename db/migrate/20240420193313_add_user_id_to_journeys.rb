class AddUserIdToJourneys < ActiveRecord::Migration[7.0]
  def change
    add_column :journeys, :user_id, :integer
    add_index :journeys, :user_id
  end
end
