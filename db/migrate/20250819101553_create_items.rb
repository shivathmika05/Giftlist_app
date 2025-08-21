class CreateItems < ActiveRecord::Migration[8.0]
  def change
    create_table :items do |t|
      t.string :name, null: false
      t.decimal :price, precision: 10, scale: 2
      t.string :link
      t.boolean :purchased, null: false, default: false
      t.references :wishlist, null: false, foreign_key: true
      t.timestamps
    end    
  end
end



