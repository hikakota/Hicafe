class CreateProductionHistories < ActiveRecord::Migration[7.0]
  def change
    create_table :production_histories do |t|
      t.references :product, null: false, foreign_key: true
      t.date :made_on
      t.text :note

      t.timestamps
    end
  end
end
