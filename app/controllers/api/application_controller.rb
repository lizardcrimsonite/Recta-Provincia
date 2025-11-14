module Api
  class ApplicationController < ActionController::API
    # 👇 Esto es lo que hace disponible authenticate_user!
    include Devise::Controllers::Helpers
    include Devise::Controllers::SignInOut

    before_action :authenticate_user!
    respond_to :json

    rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
    rescue_from JWT::ExpiredSignature, with: :expired_token
    rescue_from JWT::DecodeError, with: :invalid_token

    private

    def record_not_found
      render json: { error: 'Registro no encontrado.' }, status: :not_found
    end

    def expired_token
      render json: { error: 'Token expirado. Inicia sesión nuevamente.' }, status: :unauthorized
    end

    def invalid_token
      render json: { error: 'Token inválido o ausente.' }, status: :unauthorized
    end
  end
end
  