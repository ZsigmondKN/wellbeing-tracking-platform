class ProfileQuestionDecorator < ApplicationDecorator
  delegate_all

  def created_at
    helpers.content_tag :span, class: 'time' do
    object.created_at.strftime("%a %m/%d/%y")
    end
  end
end
