class MemberSerializer < ActiveModel::Serializer
  attributes :id,:first_name,:last_name,:country,:state,:city,:team_id, :email
end
