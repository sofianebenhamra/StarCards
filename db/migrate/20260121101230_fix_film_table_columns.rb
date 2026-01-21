class FixFilmTableColumns < ActiveRecord::Migration[8.1]
  def change
    rename_column :films, :tittle, :title
    add_column :films, :episode_id, :integer
    add_column :films, :opening_crawl, :text
    add_column :films, :director, :string
    add_column :films, :producer, :string
    add_column :films, :release_date, :string
  end
end
