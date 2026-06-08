class Receipt < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true

  has_rich_text :description
  has_many_attached :images
  has_one_attached :banner_image

  has_many :ratings, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :saved_receipts, dependent: :destroy

  validates :title, presence: true, length: { minimum: 3, maximum: 75 }
  validates :description, presence: true
  validates :tags, presence: true, length: { minimum: 3, maximum: 75 }

  def average_rating
    ratings.average(:value)&.round(1) || 0
  end

  scope :search_by_title, ->(query) {
    where("title LIKE ?", "%#{sanitize_sql_like(query)}%") if query.present?
  }

  scope :by_category, ->(category_id) {
    where(category_id: category_id) if category_id.present?
  }

  scope :sorted_by, ->(sort) {
    case sort
    when "az"   then order(title: :asc)
    when "za"   then order(title: :desc)
    when "newest" then order(created_at: :desc)
    else
      left_joins(:ratings)
        .select("receipts.*, COALESCE(AVG(ratings.value), 0) AS avg_rating")
        .group("receipts.id")
        .order("avg_rating DESC")
    end
  }
end
