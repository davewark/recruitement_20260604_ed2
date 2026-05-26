class CreateUserLevels < ActiveRecord::Migration[8.1]
  def change
    create_table(:user_levels) do |t|
      t.references(:user)
      t.integer(:level)

      t.timestamps
    end
  end
end