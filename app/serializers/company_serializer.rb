class CompanySerializer < ActiveModel::Serializer
  attributes :industry, :website, :address, :user_id
end
