class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher

  # --- Devise con JWT ---
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  # --- Roles ---
  enum :role, { cliente: "cliente", staff: "staff", admin: "admin" }, default: "cliente"

  # IMPORTANTE: Prevenir que Devise intente usar sesiones
  def self.serialize_into_session(record)
    [record.id]
  end

  def self.serialize_from_session(keys, salt)
    find_by(id: keys[0])
  end
end