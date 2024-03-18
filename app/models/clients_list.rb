# == Schema Information
#
# Table name: clients_lists
#
#  id           :bigint           not null, primary key
#  company_name :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
class ClientsList < ApplicationRecord
end
