class AddLabelToQuestions < ActiveRecord::Migration[7.1]
  def change
    add_column :questions, :label, :string, null: false
  end
end
