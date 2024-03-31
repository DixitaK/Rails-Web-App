# frozen_string_literal: true

# app > models
class Delivery < ApplicationRecord
  resourcify
  include Authority::Abilities
  belongs_to :order
  validates :order_date, presence: true, uniqueness: true
  audited
  has_associated_audits
end
