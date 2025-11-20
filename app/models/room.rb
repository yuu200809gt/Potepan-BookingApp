class Room < ApplicationRecord
  include ImageUploader::Attachment(:image)
  has_many :reservations
  has_many :reservations, dependent: :destroy
  belongs_to :user
  validates :name, presence: true
  validates :detail, presence: true
  validates :price, presence: true
  validates :address, presence: true
  validate :min_money

  def min_money
    if price < 1
      errors.add("料金は1円以上から設定できます。")
    end
  end
end
