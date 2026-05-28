require 'rails_helper'

RSpec.describe "Settings", type: :request do
  let(:user) { User.create!(email: 'test@example.com', password: 'password') }

  before do
    sign_in user
  end

  describe "GET /settings" do
    it "returns http success" do
      get "/settings"
      expect(response).to have_http_status(:success)
    end
  end

  describe "PATCH /settings/update_preferences" do
    it "updates the theme and locale" do
      patch "/settings/update_preferences", params: { user: { theme: "dark", locale: "en" } }
      user.reload
      expect(user.theme).to eq("dark")
      expect(user.locale).to eq("en")
    end

    it "updates only the theme via turbo_stream" do
      patch "/settings/update_preferences", params: { user: { theme: "dark" } }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
      user.reload
      expect(user.theme).to eq("dark")
    end

    it "updates only the theme via JSON and turbo_stream" do
      patch "/settings/update_preferences", 
            params: { user: { theme: "dark" } }.to_json, 
            headers: { 
              "Accept" => "text/vnd.turbo-stream.html",
              "Content-Type" => "application/json"
            }
      user.reload
      expect(user.theme).to eq("dark")
    end
  end

  describe "PATCH /settings/update_email" do
    context "with correct parameters" do
      it "updates the email address" do
        patch "/settings/update_email", params: { user: { email: "new@example.com" }, current_password: "password" }
        expect(response).to redirect_to(settings_path)
        user.reload
        expect(user.email).to eq("new@example.com")
      end

      it "returns a turbo stream success response" do
        patch "/settings/update_email", params: { user: { email: "new@example.com" }, current_password: "password" }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
        expect(response).to have_http_status(:success)
        expect(response.body).to include("settings_email")
        expect(response.body).to include("data-controller=\"toast\"")
      end
    end

    context "with incorrect parameters" do
      it "fails to update without current password" do
        patch "/settings/update_email", params: { user: { email: "new@example.com" }, current_password: "" }
        user.reload
        expect(user.email).not_to eq("new@example.com")
      end

      it "fails to update with incorrect current password" do
        patch "/settings/update_email", params: { user: { email: "new@example.com" }, current_password: "wrong" }
        user.reload
        expect(user.email).not_to eq("new@example.com")
      end
    end
  end

  describe "PATCH /settings/update_password" do
    context "with correct parameters" do
      it "updates the password and keeps the user signed in" do
        patch "/settings/update_password", params: { user: { password: "newpassword", password_confirmation: "newpassword" }, current_password: "password" }
        expect(response).to redirect_to(settings_path)
        user.reload
        expect(user.valid_password?("newpassword")).to be true
      end

      it "returns a turbo stream success response" do
        patch "/settings/update_password", params: { user: { password: "newpassword", password_confirmation: "newpassword" }, current_password: "password" }, headers: { "Accept" => "text/vnd.turbo-stream.html" }
        expect(response).to have_http_status(:success)
        expect(response.body).to include("settings_password")
        expect(response.body).to include("data-controller=\"toast\"")
      end
    end

    context "with incorrect parameters" do
      it "fails with mismatched confirmation" do
        patch "/settings/update_password", params: { user: { password: "newpassword", password_confirmation: "different" }, current_password: "password" }
        user.reload
        expect(user.valid_password?("password")).to be true
      end

      it "fails with incorrect current password" do
        patch "/settings/update_password", params: { user: { password: "newpassword", password_confirmation: "newpassword" }, current_password: "wrong" }
        user.reload
        expect(user.valid_password?("password")).to be true
      end
    end
  end
end

