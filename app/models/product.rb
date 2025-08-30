class Product < ApplicationRecord
  belongs_to :user
  has_many_attached :images
  validate :images_size
  # has_many_attached :featured_images

  private

  # def images_size
  #   if images.attached? && images.byte_size > 100.kilobytes
  #     errors.add(:images, "is too big. Maximum size allowed is 100 KB.")
  #   end
  # end
  def images_size
    if images.attached?
      images.each do |image|
        if image.byte_size > 100.kilobytes
          errors.add(:images, "each image must be less than 100 KB")
        end
      end
    end
  end
end
