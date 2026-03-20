require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Mailer URL (Devise needs this)
  config.action_mailer.default_url_options = { host: 'localhost', port: 3000 }

  # Reload code automatically
  config.enable_reloading = true

  # Do not eager load
  config.eager_load = false

  # Show full errors
  config.consider_all_requests_local = true

  # Enable server timing
  config.server_timing = true

  # Caching
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.action_controller.perform_caching = true
    config.action_controller.enable_fragment_cache_logging = true
    config.public_file_server.headers = { "cache-control" => "public, max-age=#{2.days.to_i}" }
  else
    config.action_controller.perform_caching = false
  end

end
