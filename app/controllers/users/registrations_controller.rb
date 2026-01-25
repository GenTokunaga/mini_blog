class Users::RegistrationsController < Devise::RegistrationsController
  protected

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: %i[email profile blog_url])
  end

  def after_sign_up_path_for(resource)
    root_path
  end
end
