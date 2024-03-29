# frozen_string_literal: true

# app > presenters
class OrderPresenter < SimpleDelegator
  include ApplicationHelper

  def model
    __getobj__
  end  
end
