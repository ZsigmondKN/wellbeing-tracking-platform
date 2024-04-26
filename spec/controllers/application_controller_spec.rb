require 'rails_helper'

RSpec.feature "UserSignIns", type: :feature do
  scenario 'admin user signs in' do
    user = User.create!(email: 'admin@example.com', password: 'password', role: 'admin')
    visit new_user_session_path
    fill_in 'Email', with: user.email
    fill_in 'Password', with: user.password
    click_button 'Log in'
    expect(page).to have_current_path(admin_dashboard_path)
  end

  scenario 'manager user signs in' do
    user = User.create!(email: 'manager@example.com', password: 'password', role: 'manager')
    visit new_user_session_path
    fill_in 'Email', with: user.email
    fill_in 'Password', with: user.password
    click_button 'Log in'
    expect(page).to have_current_path(manager_dashboard_path)
  end

  scenario 'other user signs in' do
    user = User.create!(email: 'user@example.com', password: 'password', role: 'user')
    visit new_user_session_path
    fill_in 'Email', with: user.email
    fill_in 'Password', with: user.password
    click_button 'Log in'
    expect(page).to have_current_path(employee_dashboard_path)
  end
end