class AddPremiumToWebhooks < ActiveRecord::Migration[8.1]
  def change
    add_column :webhooks, :premium, :boolean, default: false
  end
end
