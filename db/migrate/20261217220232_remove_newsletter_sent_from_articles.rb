class RemoveNewsletterSentFromArticles < ActiveRecord::Migration[8.1]
  def change
    remove_column :solutions, :newsletter_sent, :boolean
    remove_column :projects, :newsletter_sent, :boolean
    remove_column :products, :newsletter_sent, :boolean
  end
end
