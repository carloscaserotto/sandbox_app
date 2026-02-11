module AppConfig
    ADMIN_USER = ENV.fetch("ADMIN_USER", nil)
    ADMIN_PASSWORD = ENV.fetch("ADMIN_PASSWORD", nil)
  end
  