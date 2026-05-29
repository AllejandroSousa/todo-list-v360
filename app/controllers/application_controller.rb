class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :set_locale

  protected

  def authenticate_user!
    if user_signed_in?
      super
    else
      redirect_to unauthenticated_root_path, alert: "Você precisa estar logado para acessar esta página."
    end
  end

  private

  def set_locale
    I18n.locale = params[:locale] || session[:locale] || current_user&.locale || I18n.default_locale
    session[:locale] = I18n.locale if params[:locale].present?
  end
end
