class AdminUser < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable

  # パスワード関連カラムは検索対象から除外
  def self.ransackable_attributes(auth_object = nil)
    %w[created_at email id updated_at]
  end
end
