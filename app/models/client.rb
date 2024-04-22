# == Schema Information
#
# Table name: clients
#
#  id           :bigint           not null, primary key
#  company_name :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
class Client < ApplicationRecord
    validates :company_name, presence: true
end
