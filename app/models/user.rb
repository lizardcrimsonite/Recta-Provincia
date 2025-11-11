class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher

  # --- Devise con JWT ---
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  # --- Roles ---
  enum :role, { cliente: "cliente", staff: "staff", admin: "admin" }, default: "cliente"
end
