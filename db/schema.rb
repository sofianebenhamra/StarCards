# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_21_101230) do
  create_table "films", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "director"
    t.integer "episode_id"
    t.text "opening_crawl"
    t.string "producer"
    t.string "release_date"
    t.string "title"
    t.datetime "updated_at", null: false
    t.string "url"
  end

  create_table "films_people", id: false, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "film_id", null: false
    t.bigint "person_id", null: false
  end

  create_table "people", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "birth_year"
    t.datetime "created_at", null: false
    t.string "eye_color"
    t.string "gender"
    t.string "hair_color"
    t.string "height"
    t.string "mass"
    t.string "name"
    t.bigint "planet_id", null: false
    t.string "skin_color"
    t.string "species"
    t.datetime "updated_at", null: false
    t.string "url"
    t.index ["planet_id"], name: "index_people_on_planet_id"
  end

  create_table "planets", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "climate"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "gravity"
    t.string "name"
    t.string "population"
    t.string "terrain"
    t.datetime "updated_at", null: false
    t.string "url"
  end

  add_foreign_key "people", "planets"
end
