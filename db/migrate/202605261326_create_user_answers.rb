class CreateUserAnswers < ActiveRecord::Migration[8.1]
  def change
    create_table(:user_answers) do |t|
      t.references(:user)
      t.references(:question)
      t.references(:answer)

      t.timestamps
    end
  end
end