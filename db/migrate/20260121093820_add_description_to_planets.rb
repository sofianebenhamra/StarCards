class AddDescriptionToPlanets < ActiveRecord::Migration[8.1]
  def change
    add_column :planets, :description, :text
  end
end
