class ApplicationController < ActionController::Base
    # Disable this due to codespace url mismatch
    skip_before_action :verify_authenticity_token

    # In the absence of authentication system, just use the most recently created user.
    def current_user
      @current_user ||= User.last
    end
end

