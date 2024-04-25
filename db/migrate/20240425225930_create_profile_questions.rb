class CreateProfileQuestions < ActiveRecord::Migration[7.0]
  def change
    create_table :profile_questions do |t|
      t.integer :has_care_respon
      t.integer :care_respon_value
      t.integer :has_dv
      t.integer :has_disability
      t.string :neurodiversity
      t.string :disability_type
      t.string :health_support_needed
      t.integer :work_stress
      t.integer :negative_impact
      t.string :improvement
      t.integer :manage_finances
      t.integer :debt_issues
      t.integer :smokes
      t.integer :exercises
      t.integer :alcohol
      t.integer :drugs
      t.integer :internet

      t.timestamps
    end
  end
end
