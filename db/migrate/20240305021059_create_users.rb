class CreateUsers < ActiveRecord::Migration[7.0]
  def change
    create_table :users do |t|
      t.string :email
      t.string :password_digest
      t.string :company_code
      t.string :department

      t.timestamps
    end
  end
end
