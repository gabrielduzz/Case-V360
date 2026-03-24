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

  describe "GET /lists/:id" do
    it "allows an authenticated user to download the list items as CSV" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista CSV", user: user)
      Item.create!(description: "Tarefa exportada", category: "Trabalho", completed: false, list: list)

      sign_in user

      get list_path(list, format: :csv)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Tarefa exportada")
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

  describe "GET /lists/:id/edit" do
    it "allows the owner to access the edit page" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista do Dono", user: user)

      sign_in user

      get edit_list_path(list)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Lista do Dono")
    end

   it "returns not found when a different user tries to access edit" do
      owner = User.create!(email: "owner@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      hacker = User.create!(email: "hacker@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      list = List.create!(title: "Lista Privada", user: owner)

      sign_in hacker

      get edit_list_path(list)
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "PATCH /lists/:id" do
    it "allows the owner to update the list" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Titulo Antigo", user: user)

      sign_in user

      patch list_path(list), params: { list: { title: "Titulo Atualizado" } }

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(lists_path)
      expect(list.reload.title).to eq("Titulo Atualizado")
    end

    it "returns not found when a different user tries to update the list" do
      owner = User.create!(email: "owner@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      hacker = User.create!(email: "hacker@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      list = List.create!(title: "Lista Privada", user: owner)

      sign_in hacker

      patch list_path(list), params: { list: { title: "Tentativa de Invasao" } }
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "DELETE /lists/:id" do
    it "allows the owner to destroy the list" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista para Excluir", user: user)

      sign_in user

      expect do
        delete list_path(list)
      end.to change(List, :count).by(-1)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(lists_path)
    end

    it "returns not found when a different user tries to destroy the list" do
      owner = User.create!(email: "owner@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      hacker = User.create!(email: "hacker@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      list = List.create!(title: "Lista Privada", user: owner)

      sign_in hacker

      delete list_path(list)
      expect(response).to have_http_status(:not_found)
    end
  end
end
