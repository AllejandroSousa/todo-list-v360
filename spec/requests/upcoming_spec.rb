require 'rails_helper'

RSpec.describe "Upcomings", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/upcoming/index"
      expect(response).to have_http_status(:success)
    end
  end

end
