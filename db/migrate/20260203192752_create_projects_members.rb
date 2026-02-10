class CreateProjectsMembers < ActiveRecord::Migration[7.1]
  def change
    create_table :projects_members do |t|
      t.references :member, null: false, foreign_key: true
      t.references :project, null: false, foreign_key: true
      t.index [:project_id,:member_id], unique:true
      t.timestamps
    end
  end
end
