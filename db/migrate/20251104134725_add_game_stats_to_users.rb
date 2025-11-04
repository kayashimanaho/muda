class AddGameStatsToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :total_points, :integer
    add_column :users, :level, :integer
    add_column :users, :title, :string
  end
end
