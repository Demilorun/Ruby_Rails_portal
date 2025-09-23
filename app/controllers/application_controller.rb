class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  before_action :authenticate_user!  # forces login before any page

  protected

  # after login → go to home
  def after_sign_in_path_for(resource)
    root_path
  end

  # after logout → go back to login
  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path
  end
end
