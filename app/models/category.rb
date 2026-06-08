class Category < ApplicationRecord
  has_many :receipts, dependent: :nullify

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
