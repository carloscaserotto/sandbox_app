# app/controllers/email_events_controller.rb
class EmailEventsController < ApplicationController
  def index
    @events = EmailEvent.desc(:created_at).limit(50)
    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end
end
