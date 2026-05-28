class SettingsController < ApplicationController
  before_action :authenticate_user!

  def index
  end

  def edit
    @update_field = params[:update_field]
  end

  def update_preferences
    old_locale = current_user.locale
    theme = preferences_params[:theme]
    locale = preferences_params[:locale]

    # Permitir atualizar individualmente ou ambos
    update_data = {}
    update_data[:theme] = theme if theme.present?
    update_data[:locale] = locale if locale.present?

    if current_user.update(update_data)
      I18n.locale = locale if locale.present?
      # Se o locale mudou, recarregamos a página inteira para recarregar todas as strings
      if locale.present? && locale != old_locale
        flash[:notice] = t('settings.preferences.success')
        redirect_to settings_path, status: :see_other
      else
        respond_to do |format|
          format.html { redirect_to settings_path, notice: t('settings.preferences.success') }
          format.turbo_stream do
            render turbo_stream: turbo_stream.append("flash_messages", partial: "shared/toast", locals: { message: t('settings.preferences.success') })
          end
        end
      end
    else
      respond_to do |format|
        format.html { redirect_to settings_path, alert: "Erro ao atualizar preferências." }
        format.turbo_stream do
          render turbo_stream: turbo_stream.append("flash_messages", partial: "shared/toast", locals: { message: "Erro ao atualizar preferências." })
        end
      end
    end
  end

  def update_email
    email = params[:user][:email]
    current_password = params[:current_password]

    if current_password.blank?
      current_user.errors.add(:base, t('settings.account.confirm_to_save'))
      render_email_form
      return
    end

    unless current_user.valid_password?(current_password)
      current_user.errors.add(:base, t('settings.account.invalid_password'))
      render_email_form
      return
    end

    if current_user.update(email: email)
      respond_to do |format|
        format.html { redirect_to settings_path, notice: t('settings.account.email_success') }
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.replace("settings_email", partial: "email_static"),
            turbo_stream.append("flash_messages", partial: "shared/toast", locals: { message: t('settings.account.email_success') })
          ]
        end
      end
    else
      render_email_form
    end
  end

  def update_password
    current_password = params[:current_password]

    if current_password.blank?
      current_user.errors.add(:base, t('settings.account.confirm_to_save'))
      render_password_form
      return
    end

    # devisec-compatible password update checks current_password
    user_params = password_params.merge(current_password: current_password)
    if current_user.update_with_password(user_params)
      bypass_sign_in(current_user)
      respond_to do |format|
        format.html { redirect_to settings_path, notice: t('settings.account.password_success') }
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.replace("settings_password", partial: "password_static"),
            turbo_stream.append("flash_messages", partial: "shared/toast", locals: { message: t('settings.account.password_success') })
          ]
        end
      end
    else
      render_password_form
    end
  end

  private

  def render_email_form
    respond_to do |format|
      format.html { render :edit, locals: { update_field: "email" } }
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace("settings_email", partial: "email_form")
      end
    end
  end

  def render_password_form
    respond_to do |format|
      format.html { render :edit, locals: { update_field: "password" } }
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace("settings_password", partial: "password_form")
      end
    end
  end

  def password_params
    params.require(:user).permit(:password, :password_confirmation)
  end

  def preferences_params
    params.require(:user).permit(:theme, :locale)
  end
end
