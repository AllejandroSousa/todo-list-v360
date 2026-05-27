require 'rails_helper'

RSpec.describe "Dashboards", type: :request do
  let(:user) { User.create!(email: 'test@example.com', password: 'password') }

  before do
    sign_in user
  end

  describe "GET /inbox" do
    it "returns http success" do
      get "/inbox"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /today" do
    it "returns http success" do
      get "/today"
      expect(response).to have_http_status(:success)
    end
  end
end
