require 'rails_helper'

RSpec.describe "Upcomings", type: :request do
  let(:user) { User.create!(email: 'test@example.com', password: 'password') }

  before do
    sign_in user
  end

  describe "GET /index" do
    it "returns http success" do
      get "/upcoming"
      expect(response).to have_http_status(:success)
    end
  end
end
