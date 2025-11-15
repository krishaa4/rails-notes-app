class Note < ApplicationRecord
  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :content, presence: true, length: { minimum: 1, maximum: 5000 }
  validates :category, presence: true
  
  # Define available categories
  CATEGORIES = [
    { name: 'Personal', color: '#FF6B6B' },
    { name: 'Work', color: '#4ECDC4' },
    { name: 'Ideas', color: '#FFD93D' },
    { name: 'Important', color: '#95E1D3' },
    { name: 'Todo', color: '#A8E6CF' }
  ]
  
  # Scopes for filtering
  scope :recent, -> { order(created_at: :desc) }
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :search, ->(query) { where("title LIKE ? OR content LIKE ?", "%#{query}%", "%#{query}%") if query.present? }
  
  # Set default color based on category
  before_save :set_color
  
  private
  
  def set_color
    category_data = CATEGORIES.find { |c| c[:name] == category }
    self.color = category_data[:color] if category_data
  end
end