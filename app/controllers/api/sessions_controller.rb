module Api
  class SessionsController < Devise::SessionsController
    respond_to :json
    
    def create
      user = User.find_by(email: sign_in_params[:email])
      
      if user&.valid_password?(sign_in_params[:password])
        # Generar token JWT manualmente
        token, payload = Warden::JWTAuth::UserEncoder.new.call(
          user, 
          :user, 
          nil
        )
        
        # Actualizar jti en la base de datos para revocación
        user.update_column(:jti, payload['jti']) if payload['jti']
        
        # Añadir token al header de respuesta
        response.set_header('Authorization', "Bearer #{token}")
        
        render json: {
          message: 'Sesión iniciada correctamente.',
          user: {
            id: user.id,
            email: user.email,
            role: user.role
          },
          token: token  # También en el body
        }, status: :ok
      else
        render json: {
          error: 'Email o contraseña incorrectos.'
        }, status: :unauthorized
      end
    end
    
    def destroy
      if current_user
        # Revocar el token cambiando el jti
        current_user.update_column(:jti, SecureRandom.uuid)
      end
      
      render json: { 
        message: 'Sesión cerrada correctamente.' 
      }, status: :ok
    end
    
    private
    
    def sign_in_params
      params.require(:user).permit(:email, :password)
    end
  end
end