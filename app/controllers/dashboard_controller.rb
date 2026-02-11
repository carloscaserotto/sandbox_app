class DashboardController < ApplicationController
    def index
      @email_events = EmailEvent.desc(:created_at).limit(20)
      @page_views = PageView.order(created_at: :desc).limit(20)
    end
end