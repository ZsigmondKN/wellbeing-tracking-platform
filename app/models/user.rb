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
class User < ApplicationRecord
  has_many :journey_surveys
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
