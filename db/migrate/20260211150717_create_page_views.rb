class CreatePageViews < ActiveRecord::Migration[8.1]
  def change
    create_table :page_views do |t|
      t.string :url
      t.string :user_agent

      t.timestamps
    end
  end
end
