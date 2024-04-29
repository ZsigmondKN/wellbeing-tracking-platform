class AddCompanyCodeToClients < ActiveRecord::Migration[7.0]
  def change
    add_column :clients, :company_code, :string
  end
end
