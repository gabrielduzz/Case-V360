require "rails_helper"

RSpec.describe "User registration", type: :system do
  before do
    driven_by(:rack_test)
  end

  describe "sign up" do
    it "registers the user successfully with valid email and matching passwords" do
      visit new_user_registration_path

      fill_in "Email", with: "jane.doe@example.com"
      fill_in "Password", with: "SecurePass123!"
      fill_in "Password confirmation", with: "SecurePass123!"
      click_button "Sign up"

      expect(page).to have_current_path(root_path)
      expect(page).to have_content("Welcome! You have signed up successfully.")
      expect(page).to have_content("jane.doe@example.com")
    end

    it "shows validation errors when the email is invalid or the passwords do not match" do
      visit new_user_registration_path

      fill_in "Email", with: "invalid_email"
      fill_in "Password", with: "SecurePass123!"
      fill_in "Password confirmation", with: "DifferentPass123!"
      click_button "Sign up"

      expect(page).to have_current_path(user_registration_path)
      expect(page).to have_content("Email is invalid")
      expect(page).to have_content("Password confirmation doesn't match Password")
    end
  end
end
