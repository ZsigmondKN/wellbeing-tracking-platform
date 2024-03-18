class CreateClientsList < ActiveRecord::Migration[7.0]
  def change
    create_table :clients_lists do |t|
      t.string :company_name

      t.timestamps
    end
  end
end