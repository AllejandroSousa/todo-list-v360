require 'rails_helper'

RSpec.describe "Help", type: :request do
  let(:user) { User.create!(email: 'test-help@example.com', password: 'password') }

  before do
    sign_in user
  end

  describe "GET /help/filters" do
    it "returns http success" do
      get "/help/filters"
      expect(response).to have_http_status(:success)
      expect(response.body).to include("How to use Filters")
    end
  end
end
