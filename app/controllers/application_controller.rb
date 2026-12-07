class ApplicationController < ActionController::Base
  @@hit_count = 0
  before_action do
    if request.format.html?
      @@hit_count += 1
      @hit_count = @@hit_count
      # puts "HIT: #{@@hit_count} | #{request.method} | #{request.fullpath}"
    end
  end
  before_action :set_user_ip
  around_action :measure_execution_time
  before_action :set_i18n_locale_from_params
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  include ActiveStorage::SetCurrent
  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  def set_i18n_locale_from_params
    if params[:locale]
      if I18n.available_locales.map(&:to_s).include?(params[:locale])
        I18n.locale = params[:locale]
      else
        flash.now[:notice] =
          "#{params[:locale]} translation not available"
        logger.error flash.now[:notice]
      end
    end
  end

  private

  def measure_execution_time
    start_time = Time.now
    yield
    duration = (Time.now - start_time) * 1000
    response.headers["x-responded-in"] = "#{duration.round(2)}ms"
  end
  def set_user_ip
    @user_ip = request.remote_ip
  end
end
