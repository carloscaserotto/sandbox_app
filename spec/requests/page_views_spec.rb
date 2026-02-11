require 'rails_helper'

RSpec.describe "PageViews", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/page_views/index"
      expect(response).to have_http_status(:success)
    end
  end

end
