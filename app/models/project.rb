class Project < ApplicationRecord
  has_many :projects_members , dependent: :destroy
  has_many :members, through: :projects_members
end
