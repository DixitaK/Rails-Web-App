require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module RailsWebApp
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.0
    
    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    config.to_prepare do
      # Configure single controller layout
      Devise::SessionsController.layout "login"
    end
    
    # config.datafile = config_for(:datafile)
    # config.elastic = config_for(:elastic)
    config.eager_load_paths << Rails.root.join('presenters')
    config.eager_load_paths << Rails.root.join('lib')
    ActiveRecord.use_yaml_unsafe_load = true
  end
end
