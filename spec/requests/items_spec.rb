# spec/requests/items_spec.rb
require "rails_helper"

RSpec.describe "Items", type: :request do
  describe "POST /lists/:list_id/items" do
    it "creates an item associated with the list and redirects back to the list" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      list = List.create!(title: "Work Tasks", user: user)

      sign_in user

      expect do
        post list_items_path(list), params: { item: { description: "Finish report", category: "Trabalho", completed: false } }
      end.to change(Item, :count).by(1)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(list_path(list))

      item = Item.last
      expect(item.list).to eq(list)
      expect(item.description).to eq("Finish report")
      expect(item.category).to eq("Trabalho")
      expect(item.completed).to eq(false)
    end

    it "returns not_found when the user tries to add an item to another user's list" do
      owner = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      hacker = User.create!(
        email: "hacker@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      foreign_list = List.create!(title: "Private List", user: owner)

      sign_in hacker

      expect do
        post list_items_path(foreign_list), params: { item: { description: "Intrusion attempt", category: "Trabalho", completed: false } }
      end.not_to change(Item, :count)

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "PATCH /lists/:list_id/items/:id" do
    it "toggles the item completed status when no parameters are sent" do
      user = User.create!(email: "owner@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      list = List.create!(title: "Work Tasks", user: user)
      item = Item.create!(description: "Finish report", category: "Pessoal", completed: false, list: list)

      sign_in user

      # Envia requisição sem parâmetros (simula o botão de OK)
      patch list_item_path(list, item)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(list_path(list))
      expect(item.reload.completed).to eq(true)
    end

    it "updates the category when item parameters are sent" do
      user = User.create!(email: "owner@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      list = List.create!(title: "Work Tasks", user: user)
      item = Item.create!(description: "Finish report", category: "Pessoal", completed: false, list: list)

      sign_in user

      # Envia os parâmetros do formulário
      patch list_item_path(list, item), params: { item: { category: "Trabalho" } }

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(list_path(list))
      expect(item.reload.category).to eq("Trabalho")
      expect(item.completed).to eq(false) # Garante que não alterou o status acidentalmente
    end

    it "returns not_found when the user tries to alter an item from another user's list" do
      owner = User.create!(email: "owner@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      hacker = User.create!(email: "hacker@example.com", password: "SecurePass123!", password_confirmation: "SecurePass123!")
      foreign_list = List.create!(title: "Private List", user: owner)
      foreign_item = Item.create!(description: "Top secret task", category: "Privado", completed: false, list: foreign_list)

      sign_in hacker

      patch list_item_path(foreign_list, foreign_item), params: { item: { category: "Invasao" } }

      expect(response).to have_http_status(:not_found)
      expect(foreign_item.reload.completed).to eq(false)
      expect(foreign_item.category).to eq("Privado")
    end
  end
end
