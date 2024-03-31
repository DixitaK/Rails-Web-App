# frozen_string_literal: true

# app > models
class Order < ApplicationRecord
  resourcify
  include Authority::Abilities
  validates :name, presence: true, length: {minimum: 5}, uniqueness: true
  validates :order_type, presence: true
  has_many :deliveries, dependent: :destroy
  audited

  def self.ransackable_attributes(auth_object = nil)
    ["created_at", "id", "name", "order_type", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["audits", "deliveries", "roles"]
  end
end
