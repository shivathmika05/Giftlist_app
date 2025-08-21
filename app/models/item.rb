class Item < ApplicationRecord
  belongs_to :wishlist

  validates :name, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :link, format: { with: URI::DEFAULT_PARSER.make_regexp }, allow_blank: true
end

