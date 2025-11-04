class CreateMudaActions < ActiveRecord::Migration[7.1]
  def change
    create_table :muda_actions do |t|
      t.references :user, null: false, foreign_key: true
      t.text :content
      t.integer :points

      t.timestamps
    end
  end
end
