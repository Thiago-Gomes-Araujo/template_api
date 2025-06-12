require_relative "boot"

require "rails"
# Pick the frameworks you want:
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_mailbox/engine"
require "action_text/engine"
require "action_view/railtie"
require "action_cable/engine"
# require "rails/test_unit/railtie"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Atletica
   class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

   
    config.autoload_lib(ignore: %w[assets tasks])

    
    # Set default locale to Brazilian Portuguese
    config.i18n.default_locale = :'pt-BR'
    # Specify available locales
    config.i18n.available_locales = [:'pt-BR', :en]

   
    # Adiciona comandos e handlers ao autoload paths
    config.autoload_paths += Dir["#{config.root}/app/{commands,handlers,queries}"]
    config.autoload_paths << Rails.root.join('lib')


    config.api_only = true
  end
end
