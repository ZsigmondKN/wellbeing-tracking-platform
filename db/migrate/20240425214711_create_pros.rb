class CreatePros < ActiveRecord::Migration[7.0]
  def change
    create_table :pros do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.text :description
      t.decimal :cost

      t.timestamps
    end
  end
end
