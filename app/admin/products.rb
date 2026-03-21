ActiveAdmin.register Product do
  permit_params :name, :category, :description, :expiry_info, :image_url,
                :recipe, :ingredients, :memo, :cost,
                :main_ingredient_season, :freezable

  index do
    selectable_column
    id_column
    column :name
    column :category
    column :cost
    column :freezable
    column :created_at
    actions
  end

  show do
    attributes_table do
      row :name
      row :category
      row :description
      row :expiry_info
      row :cost
      row :main_ingredient_season
      row :freezable
      row :recipe
      row :ingredients
      row :memo
      row :created_at
    end

    panel "作成履歴" do
      table_for resource.production_histories.order(made_on: :desc) do
        column :made_on
        column :note
      end
    end

    panel "レビュー" do
      table_for resource.reviews.includes(:user) do
        column :user
        column :rank
        column :content
        column :created_at
      end
    end
  end

  form do |f|
    f.inputs "基本情報" do
      f.input :name
      f.input :category, as: :select, collection: Product.categories.keys
      f.input :description
      f.input :expiry_info
      f.input :image_url
    end
    f.inputs "管理情報" do
      f.input :recipe
      f.input :ingredients
      f.input :memo
      f.input :cost
      f.input :main_ingredient_season, as: :select, collection: Product.main_ingredient_seasons.keys, include_blank: true
      f.input :freezable
    end
    f.actions
  end

  filter :name
  filter :category, as: :select, collection: Product.categories.keys
  filter :freezable
end
