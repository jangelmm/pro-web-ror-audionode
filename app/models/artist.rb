class Artist < ApplicationRecord
  belongs_to :genre

  has_one_attached :image
  has_one_attached :audio
  has_rich_text    :description

  validates :name, presence: { message: "El nombre es obligatorio" }
  validates :link, presence: { message: "El link es obligatorio" }
end
