RSpec.describe ProfileQuestionDecorator do
    describe '#created_at' do
      it 'returns the created_at time in the correct format' do
        user = create(:user) # Assumes you have a User factory defined
        profile_question = create(:profile_question, user_id: user.id, created_at: Time.new(2022, 1, 1))
        decorator = ProfileQuestionDecorator.new(profile_question)
  
        expect(decorator.created_at).to eq('<span class="time">Sat 01/01/22</span>')
      end
    end
  end