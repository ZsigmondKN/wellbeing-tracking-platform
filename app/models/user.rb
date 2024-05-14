# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  company_code           :string
#  current_sign_in_at     :datetime
#  current_sign_in_ip     :string
#  department             :string
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  last_sign_in_at        :datetime
#  last_sign_in_ip        :string
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  role                   :integer
#  sign_in_count          :integer          default(0), not null
#
# Indexes
#
#  index_users_on_email                 (email) UNIQUE
#  index_users_on_reset_password_token  (reset_password_token) UNIQUE
#
class User < ApplicationRecord
  has_many :clients
  has_many :journey_surveys, dependent: :destroy
  has_many :profile_questions, dependent: :destroy
  has_many :wellbeing_surveys, dependent: :destroy

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
         :trackable

  enum role: { admin: 0, manager: 1, user: 2 }

  after_initialize :set_default_role, if: :new_record?

  private

  def set_default_role
    self.role ||= :user
  end


end
