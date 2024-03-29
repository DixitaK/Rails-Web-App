# frozen_string_literal: true

# app > authorizers
class DeliveryAuthorizer < ApplicationAuthorizer
  class << self
    def creatable_by? user, order
      user.has_role_order_owner?(order) \
        || user.has_role_admin?
    end
  end

  def updatable_by?(user, order)
    owner?(user) \
      || user.has_role_order_owner?(order) \
      || user.has_role_admin?
  end

  def deletable_by?(user, order)
    owner?(user) \
      || user.has_role_admin?
  end
end
