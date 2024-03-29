# frozen_string_literal: true

# app > models
class Order < ApplicationRecord
  # role
  resourcify
  include Authority::Abilities
end
