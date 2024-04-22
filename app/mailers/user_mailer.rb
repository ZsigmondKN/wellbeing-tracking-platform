# app/mailers/user_mailer.rb

class UserMailer < ApplicationMailer
    def test(user)
      @user = user
      mail(to: @user.email, subject: 'Welcome to Our Site!')
    end
  end