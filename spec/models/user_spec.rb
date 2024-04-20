# == Schema Information
#
# Table name: users
#
#  id              :bigint           not null, primary key
#  company_code    :string
#  department      :string
#  email           :string
#  password_digest :string
#  role            :integer
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
require 'rails_helper'

RSpec.describe User, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"

  describe 'role' do
    it 'is set to :user by default' do
      user = User.new
      expect(user.role).to eq ('user')
    end
  end
end
