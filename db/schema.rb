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

ActiveRecord::Schema[7.0].define(version: 2024_05_08_221417) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "clients", force: :cascade do |t|
    t.string "company_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "company_code"
  end

  create_table "delayed_jobs", force: :cascade do |t|
    t.integer "priority", default: 0, null: false
    t.integer "attempts", default: 0, null: false
    t.text "handler", null: false
    t.text "last_error"
    t.datetime "run_at"
    t.datetime "locked_at"
    t.datetime "failed_at"
    t.string "locked_by"
    t.string "queue"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["priority", "run_at"], name: "delayed_jobs_priority"
  end

  create_table "journey_surveys", force: :cascade do |t|
    t.integer "confidence"
    t.integer "wellbeing"
    t.integer "relationship"
    t.integer "financial"
    t.integer "stress"
    t.integer "alcohol"
    t.integer "exercise"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["user_id"], name: "index_journey_surveys_on_user_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.decimal "cost"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "profile_questions", force: :cascade do |t|
    t.integer "has_care_respon"
    t.integer "care_respon_value"
    t.integer "has_dv"
    t.integer "has_disability"
    t.string "neurodiversity"
    t.string "disability_type"
    t.string "health_support_needed"
    t.integer "work_stress"
    t.integer "negative_impact"
    t.string "improvement"
    t.integer "manage_finances"
    t.integer "debt_issues"
    t.integer "smokes"
    t.integer "exercises"
    t.integer "alcohol"
    t.integer "drugs"
    t.integer "internet"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_profile_questions_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.string "session_id", null: false
    t.text "data"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["session_id"], name: "index_sessions_on_session_id", unique: true
    t.index ["updated_at"], name: "index_sessions_on_updated_at"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.string "company_code"
    t.string "department"
    t.integer "role"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "wellbeing_surveys", force: :cascade do |t|
    t.integer "user_id"
    t.integer "optimism"
    t.integer "useful"
    t.integer "relaxed"
    t.integer "problems"
    t.integer "thinking"
    t.integer "closeness"
    t.integer "decisiveness"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["closeness"], name: "index_wellbeing_surveys_on_closeness"
    t.index ["decisiveness"], name: "index_wellbeing_surveys_on_decisiveness"
    t.index ["optimism"], name: "index_wellbeing_surveys_on_optimism"
    t.index ["problems"], name: "index_wellbeing_surveys_on_problems"
    t.index ["relaxed"], name: "index_wellbeing_surveys_on_relaxed"
    t.index ["thinking"], name: "index_wellbeing_surveys_on_thinking"
    t.index ["useful"], name: "index_wellbeing_surveys_on_useful"
  end

  add_foreign_key "journey_surveys", "users"
  add_foreign_key "profile_questions", "users"
  add_foreign_key "wellbeing_surveys", "users"
end
