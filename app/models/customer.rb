class Customer < ApplicationRecord
  has_one_attached :image
  
  # Validations
  validates :full_name, presence: true
  validates :phone_number, format: { with: /\A\d{10}\z/, message: "must be 10 digits" }, allow_blank: true
  
  # Only ransackable attributes, NO associations
  def self.ransackable_attributes(auth_object = nil)
    ["full_name", "phone_number", "email_address", "notes", "created_at", "updated_at"]
  end
end