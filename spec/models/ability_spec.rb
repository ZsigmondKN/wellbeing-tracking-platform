# spec/models/ability_spec.rb

require 'rails_helper'
require 'cancan/matchers'

RSpec.describe Ability, type: :model do
  subject(:ability) { Ability.new(user) }

  context 'when user is admin' do
    let(:user) { create(:user, role: :admin) }

    it 'can manage all' do
      is_expected.to be_able_to(:manage, :all)
    end
  end

  context 'when user is not admin' do
    let(:user) { create(:user, role: :user) }
  
    it 'can read all' do
      is_expected.to be_able_to(:read, :all)
    end
  end
end