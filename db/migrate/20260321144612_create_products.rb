class CreateProducts < ActiveRecord::Migration[7.0]
  def change
    create_table :products do |t|
      t.string  :name,                   null: false
      t.integer :category,               null: false
      t.text    :description
      t.string  :expiry_info
      t.string  :image_url
      t.text    :recipe
      t.text    :ingredients
      t.text    :memo
      t.decimal :cost,                   precision: 8, scale: 2
      t.string  :main_ingredient_season
      t.boolean :freezable,              null: false, default: false

      t.timestamps
    end
  end
end
