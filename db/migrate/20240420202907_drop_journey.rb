class DropJourney < ActiveRecord::Migration[7.0]
  def change
    drop_table :journeys
  end
end
