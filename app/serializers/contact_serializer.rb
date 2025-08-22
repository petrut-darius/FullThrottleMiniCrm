class ContactSerializer < ActiveModel::Serializer
  attributes :full_name, :contact_addresses, :role, :company, :user_id
  belongs_to :company, serializer: CompanySerializer

  def full_name
    "#{object.first_name} #{object.last_name}"
  end

  def contact_addresses
    "#{object.phone} / #{object.email}"
  end
end
