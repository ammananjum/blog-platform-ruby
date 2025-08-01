class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy 
  before_validation :generate_slug

  validates :title, :body, :status, presence: true
  validates :slug, uniqueness: true

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug = title.parameterize if title.present?
  end
end
