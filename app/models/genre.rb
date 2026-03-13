class Genre < ApplicationRecord
  has_many :artists, dependent: :destroy

  has_one_attached :image

  validates :name,        presence: { message: "El nombre es obligatorio" }
  validates :description, presence: { message: "La descripcion es obligatoria" }
end
