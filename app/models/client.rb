# == Schema Information
#
# Table name: clients
#
#  id           :bigint           not null, primary key
#  company_code :string
#  company_name :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
class Client < ApplicationRecord
    belongs_to :user, primary_key: 'company_code', foreign_key: 'company_code'
    accepts_nested_attributes_for :user

    before_save :add_company_code

    private
  
    def add_company_code
      self.user.company_code = self.company_code
      self.user.role = 'manager'
    end

    validates :company_name, presence: true
end
