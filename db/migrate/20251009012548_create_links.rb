class CreateLinks < ActiveRecord::Migration[7.0]
  def change
    create_table :links do |t|
      t.string :original_url, null: false
      t.string :slug, null: false, index: { unique: true }
      t.references :user, null: false, foreign_key: true
      t.integer :visits, default: 0, null: false
      t.string :title
      t.timestamps
    end
  end
end
