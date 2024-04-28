# spec/mailers/user_mailer_spec.rb

require "rails_helper"

RSpec.describe UserMailer, type: :mailer do
  describe 'test' do
    let(:user) { User.new(email: 'test@example.com', password: 'password', role: :user) }
    let(:mail) { UserMailer.test(user) }

    it 'renders the headers' do
      expect(mail.subject).to eq('Welcome to Our Site!')
      expect(mail.to).to eq([user.email])
      expect(mail.from).to eq(['no-reply@sheffield.ac.uk'])
    end

    it 'uses the correct layout' do
      expect(mail.body.encoded).to match(/<!DOCTYPE html>/) # assuming "mailer" layout includes this DOCTYPE declaration
    end
  end
end