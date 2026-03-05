class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title, null: false, limit: 100
      t.string :url, null: false, limit: 255
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
