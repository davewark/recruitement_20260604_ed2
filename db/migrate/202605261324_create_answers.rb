class CreateAnswers < ActiveRecord::Migration[8.1]
  def change
    create_table(:answers) do |t|
      t.references(:question)
      t.text(:body)
      t.boolean(:correct)

      t.timestamps
    end
  end
end