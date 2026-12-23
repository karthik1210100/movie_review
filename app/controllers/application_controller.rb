class ApplicationController < ActionController::Base
  rescue_from CanCan::AccessDenied do
    respond_to do |format|
      format.html { redirect_to root_path, alert: "You can only change your own content.", status: :see_other }
      format.json { head :forbidden }
    end
  end

  # before_action :configure_permitted_parameters, if: :devise_controller?
  # before_action :configure, if: :devise_controller?
  # protected
  #
  # def configure_permitted_parameters
  #   devise_parameter_sanitizer.permit(:sign_up) do |user_params|
  #     user_params.permit( :email, :password, :password_confirmation, :avatar)
  #   end
  # end
  # def configure
  #   devise_parameter_sanitizer.permit(:account_update) do |user_params|
  #     user_params.permit( :email, :password, :password_confirmation, :current_password, :avatar)
  #   end
  # end
end
