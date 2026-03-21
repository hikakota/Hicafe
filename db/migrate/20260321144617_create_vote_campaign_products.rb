class CreateVoteCampaignProducts < ActiveRecord::Migration[7.0]
  def change
    create_table :vote_campaign_products do |t|
      t.references :vote_campaign, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true

      t.timestamps
    end

    add_index :vote_campaign_products, [:vote_campaign_id, :product_id], unique: true
  end
end
