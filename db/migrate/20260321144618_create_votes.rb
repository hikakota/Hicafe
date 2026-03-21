class CreateVotes < ActiveRecord::Migration[7.0]
  def change
    create_table :votes do |t|
      t.references :vote_campaign, null: false, foreign_key: true
      t.references :user,          null: true,  foreign_key: true  # 未ログイン許容
      t.references :product,       null: true,  foreign_key: true  # 自由記入時はNULL
      t.string     :free_text

      t.timestamps
    end

    add_index :votes, [:user_id, :vote_campaign_id], unique: true
  end
end
