require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  describe '#employee_list' do
    it 'returns users with the given company code' do
      user = create(:user, company_code: 'test_code')
      expect(helper.employee_list('test_code')).to include(user)
    end
  end

  describe '#find_company_name' do
    it 'returns the company name for the given company code' do
      client = create(:client, company_code: 'test_code', company_name: 'Test Company')
      expect(helper.find_company_name('test_code')).to eq('Test Company')
    end
  end

  describe '#find_manager' do
    it 'returns the manager for the given company code' do
      manager = create(:user, company_code: 'test_code', role: 1)
      expect(helper.find_manager('test_code')).to eq(manager)
    end
  end
end