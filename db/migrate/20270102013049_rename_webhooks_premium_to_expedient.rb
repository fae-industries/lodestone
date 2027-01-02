class RenameWebhooksPremiumToExpedient < ActiveRecord::Migration[8.1]
  def change
    rename_column :webhooks, :premium, :expedient
  end
end
