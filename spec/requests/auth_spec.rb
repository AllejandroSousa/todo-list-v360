require 'rails_helper'

RSpec.describe "Authentication", type: :request do
  describe "GET /users/sign_in" do
    it "renders the login page" do
      get new_user_session_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include(I18n.t("auth.login.title"))
    end
  end

  describe "GET /users/sign_up" do
    it "renders the registration page" do
      get new_user_registration_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include(I18n.t("auth.signup.title"))
    end
  end

  describe "User Registration" do
    it "creates a new user and redirects" do
      expect {
        post user_registration_path, params: {
          user: {
            email: "test@example.com",
            password: "password123",
            password_confirmation: "password123"
          }
        }
      }.to change(User, :count).by(1)

      expect(response).to have_http_status(:redirect)
    end
  end

  describe "User Login" do
    let(:user) { create(:user, email: "login@example.com", password: "password123") }

    it "logs the user in" do
      post user_session_path, params: {
        user: {
          email: user.email,
          password: "password123"
        }
      }
      
      expect(response).to have_http_status(:redirect)
      # We could also test for redirect location or signed_in? if we had a helper,
      # but standard devise test checks for a redirect on successful login.
    end
  end
end
