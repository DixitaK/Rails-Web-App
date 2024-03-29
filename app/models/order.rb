# frozen_string_literal: true

# app > models
class Order < ApplicationRecord
  resourcify
  include Authority::Abilities
  validates :name, presence: true, length: {minimum: 5}, uniqueness: true
  validates :order_type, presence: true
  has_many :deliveries
end
