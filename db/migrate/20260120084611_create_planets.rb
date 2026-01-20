class CreatePlanets < ActiveRecord::Migration[8.1]
  def change
    create_table :planets do |t|
      t.string :name
      t.string :climate
      t.string :gravity
      t.string :url

      t.timestamps
    end
  end
end
