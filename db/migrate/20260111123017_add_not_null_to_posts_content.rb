class AddNotNullToPostsContent < ActiveRecord::Migration[8.1]
  def change
    change_column_null :posts, :content, false
  end
end
