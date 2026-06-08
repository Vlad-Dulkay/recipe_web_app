class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { user: 0, admin: 1 }

  has_many :receipts, dependent: :nullify
  has_many :ratings, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :saved_receipts, dependent: :destroy

  validates :username,
    presence: true,
    uniqueness: { case_sensitive: false },
    length: { minimum: 2, maximum: 30 },
    format: { with: /\A[a-zA-Zа-яА-ЯіІїЇєЄ0-9_]+\z/, message: "може містити лише літери, цифри та підкреслення" }

  def self.find_for_database_authentication(warden_conditions)
    conditions = warden_conditions.dup
    login = conditions.delete(:username)
    where(conditions.to_hash)
      .where("lower(username) = :value", value: login.to_s.downcase)
      .first
  end
end
