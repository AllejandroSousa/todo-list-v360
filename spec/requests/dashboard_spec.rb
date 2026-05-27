require 'rails_helper'

RSpec.describe "Dashboards", type: :request do
  describe "GET /inbox" do
    it "returns http success" do
      get "/dashboard/inbox"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /today" do
    it "returns http success" do
      get "/dashboard/today"
      expect(response).to have_http_status(:success)
    end
  end

end
