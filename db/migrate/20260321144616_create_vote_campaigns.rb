class CreateVoteCampaigns < ActiveRecord::Migration[7.0]
  def change
    create_table :vote_campaigns do |t|
      t.string   :title,       null: false
      t.text     :description
      t.boolean  :active,      null: false, default: false
      t.datetime :starts_at
      t.datetime :ends_at

      t.timestamps
    end
  end
end
