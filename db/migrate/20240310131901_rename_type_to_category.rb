class RenameTypeToCategory < ActiveRecord::Migration[7.0]
  def change
    rename_column :journeys, :type, :jType
  end
end
