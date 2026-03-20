class Artist < ApplicationRecord
  belongs_to :genre

  has_one_attached :image
  has_one_attached :audio
  has_rich_text    :description

  def thumbnail
    image.variant(
      resize_to_limit: [ 400, 400 ],
      format: :webp,
      saver: { quality: 80 }
    ).processed
  end

  validates :image,       content_type: { in: %w[image/jpeg image/png image/webp image/gif], message: "debe ser JPG, PNG, WEBP o GIF" },
                          size: { less_than: 5.megabytes, message: "no puede superar los 5 MB" },
                          allow_blank: true

  validates :name, presence: { message: "El nombre es obligatorio" }
  validates :link, presence: { message: "El link es obligatorio" }
end
