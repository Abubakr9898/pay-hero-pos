require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module PayHeroPos
  class Application < Rails::Application
    config.load_defaults 8.0

    config.autoload_lib(ignore: %w(assets tasks))

    # Allow API requests from any origin in development (tighten in production)
    config.middleware.insert_before 0, Rack::Cors do
      allow do
        origins "*"
        resource "/api/*",
          headers: :any,
          expose: %w[access-token token-type client uid expiry],
          methods: %i[get post put patch delete options head]
      end
    end
  end
end
