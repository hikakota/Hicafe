ActiveAdmin.register User do
  permit_params :name, :email, :age, :gender, :membership_rank

  index do
    selectable_column
    id_column
    column :name
    column :email
    column :age
    column :gender
    column :membership_rank
    column :created_at
    actions
  end

  show do
    attributes_table do
      row :name
      row :email
      row :age
      row :gender
      row :membership_rank
      row :created_at
    end
  end

  filter :name
  filter :email
  filter :gender, as: :select, collection: User.genders
  filter :membership_rank, as: :select, collection: User.membership_ranks
end
