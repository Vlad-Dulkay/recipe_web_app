class Receipt < ApplicationRecord
  has_rich_text :description
  has_many_attached :images
  has_one_attached :banner_image

  validates :title, presence: true, length: {minimum:3, maximum: 75}
  validates :description, presence: true
  validates :tags, presence:true, length: {minimum:3, maximum: 75}
end
