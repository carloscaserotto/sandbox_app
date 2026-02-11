require 'rails_helper'

RSpec.describe "EmailEvents", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/email_events/index"
      expect(response).to have_http_status(:success)
    end
  end

end
