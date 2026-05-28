class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  protected

  def authenticate_user!
    if user_signed_in?
      super
    else
      redirect_to unauthenticated_root_path, alert: "Você precisa estar logado para acessar esta página."
    end
  end
end
