class ApplicationController < ActionController::API
  before_action :authenticate_member!
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected
  def configure_permitted_parameters
    common_attrs = %i[
      first_name
      last_name
      city
      state
      country
      team_id
    ]
    devise_parameter_sanitizer.permit(:sign_up , keys: common_attrs)
    devise_parameter_sanitizer.permit(:account_update , keys: common_attrs)
  end
end
