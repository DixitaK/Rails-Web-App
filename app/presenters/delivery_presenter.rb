# frozen_string_literal: true

# app > presenters
class DeliveryPresenter < SimpleDelegator
  include ApplicationHelper

  def model
    __getobj__
  end
end
