# spec/requests/lists_spec.rb
require "rails_helper"

RSpec.describe "Lists", type: :request do
  describe "GET /lists" do
    it "redirects unauthenticated users to the sign in page" do
      get lists_path

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(new_user_session_path)
    end

    it "allows an authenticated user to access the index" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      get lists_path

      expect(response).to have_http_status(:ok)
    end

    it "shows only the authenticated user's lists" do
      user_a = User.create!(
        email: "usera@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      user_b = User.create!(
        email: "userb@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list_a = List.create!(title: "Lista A", user: user_a)
      List.create!(title: "Lista B", user: user_b)

      sign_in user_a

      get lists_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(list_a.title)
      expect(response.body).not_to include("Lista B")
    end
  end

  describe "GET /lists/new" do
    it "renders the new list form for authenticated users" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      get new_list_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /lists" do
    it "creates a list associated with the current_user and redirects to index with valid params" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      expect do
        post lists_path, params: { list: { title: "Nova Lista" } }
      end.to change(List, :count).by(1)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(lists_path)
      expect(List.last.user).to eq(user)
      expect(List.last.title).to eq("Nova Lista")
    end

    it "does not create a list and re-renders the form with status unprocessable_content for invalid params" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      expect do
        post lists_path, params: { list: { title: "" } }
      end.not_to change(List, :count)

      expect(response).to have_http_status(:unprocessable_content)
    end
  end
end
