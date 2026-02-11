class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :authenticate_admin!

  private

  def authenticate_admin!
    return if Rails.env.development?

    authenticate_or_request_with_http_basic do |username, password|
      ActiveSupport::SecurityUtils.secure_compare(
        username,
        ENV.fetch("ADMIN_USER")
      ) &
      ActiveSupport::SecurityUtils.secure_compare(
        password,
        ENV.fetch("ADMIN_PASSWORD")
      )
    end
  end

end
