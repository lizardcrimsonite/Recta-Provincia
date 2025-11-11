module Api
  class SessionsController < Devise::SessionsController
    respond_to :json

    # 👇 Solo esta línea (sin skip_before_action)
    protect_from_forgery with: :null_session

    def create
      user = User.find_by(email: params[:user][:email])

      if user && user.valid_password?(params[:user][:password])
        token, payload = Warden::JWTAuth::UserEncoder.new.call(user, :user, nil)
        render json: {
          message: "Sesión iniciada correctamente.",
          user: {
            id: user.id,
            email: user.email,
            role: user.role
          },
          token: token
        }, status: :ok
      else
        render json: { error: "Email o contraseña incorrectos." }, status: :unauthorized
      end
    end

    def destroy
      render json: { message: "Sesión cerrada correctamente." }, status: :ok
    end
  end
end
 