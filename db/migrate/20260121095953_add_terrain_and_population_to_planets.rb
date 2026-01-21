class AddTerrainAndPopulationToPlanets < ActiveRecord::Migration[8.1]
  def change
    add_column :planets, :terrain, :string
    add_column :planets, :population, :string
  end
end
