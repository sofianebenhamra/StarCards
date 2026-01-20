class CreateFilms < ActiveRecord::Migration[8.1]
  def change
    create_table :films do |t|
      t.string :tittle
      t.string :url

      t.timestamps
    end
  end
end
