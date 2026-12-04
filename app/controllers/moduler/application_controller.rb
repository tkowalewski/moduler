module Moduler
  class ApplicationController < ActionController::Base
    include Authentication
    include RestrictAdministratorAccess
    include RequireDocumentAcceptance
    include UserTimeZone
    include Pundit::Authorization

    default_form_builder FormBuilder

    prepend_before_action :set_current_request
    before_action :set_locale

    rescue_from Pundit::NotAuthorizedError, with: :not_authorized

    helper_method :current_user, :current_organization, :current_membership, :can?

    private

    # The request of audit events (see Moduler::Audit).
    def set_current_request
      Current.ip_address = request.remote_ip
      Current.request_id = request.request_id
    end

    def set_locale
      I18n.locale = current_user ? current_user.locale || I18n.default_locale : I18n.default_locale
    end

    def current_user
      Current.user
    end

    def current_organization
      Current.organization
    end

    def current_membership
      Current.membership
    end

    # Whether the signed-in user's role in the current organization grants the
    # permission (one of `permissions` in config/moduler.yml). Always false
    # outside an organization (see OrganizationScoped).
    def can?(permission)
      current_membership&.permission?(permission) || false
    end

    def not_authorized
      redirect_to current_home_path, alert: t("moduler.flash.not_authorized")
    end
  end
end
