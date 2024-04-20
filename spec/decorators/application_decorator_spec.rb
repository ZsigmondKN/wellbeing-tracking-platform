# spec/decorators/application_decorator_spec.rb

require 'rails_helper'

RSpec.describe ApplicationDecorator, type: :decorator do
  describe '.collection_decorator_class' do
    it 'returns PaginatingDecorator' do
      expect(described_class.collection_decorator_class).to eq(PaginatingDecorator)
    end
  end
end