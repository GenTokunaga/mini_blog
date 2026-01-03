require "rails_helper"

RSpec.describe Post, type: :request do
  describe "root posts#index" do
    it "[正常系]Postが降順で作成され正常に画面遷移すること" do
      old_post = Post.create!(content: "old", created_at: 1.day.ago)
      new_post = Post.create!(content: "new", created_at: Time.current)
      get root_path
      body = response.body
      expect(body.index("new")).to be < body.index("old")
      expect(response).to have_http_status(200)
    end
  end

  describe "post /posts/new posts#new" do
    it "[正常系]正常に画面遷移すること" do
      get "/posts/new"
      expect(response).to have_http_status(200)
    end
  end

  describe "post /posts posts#create" do
    it "[正常系]Postが作成されリダイレクトされること" do
      expect {
        post "/posts", params: { post: { content: "Success" } }
      }.to change(Post, :count).by(1)
      expect(response).to have_http_status(302)
    end

    it "[異常系]空文字パラメータの時HTTPステータスが422になること" do
      post "/posts", params: {
        post: { content: "" }
      }
      expect(response).to have_http_status(422)
    end
  end
end