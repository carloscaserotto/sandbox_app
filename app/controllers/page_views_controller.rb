class PageViewsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]
  
  def index
    @page_views = PageView.order(created_at: :desc).limit(50)
    
    respond_to do |format|
      format.html
      format.json { render json: @page_views }
    end
  end

  def create
    @page_view = PageView.new(page_view_params)

    respond_to do |format|
      if @page_view.save
        format.html { render turbo_stream: turbo_stream.append("page_views_list", partial: "page_views/page_view", locals: { page_view: @page_view }) }
        format.json { render json: @page_view, status: :created }
      else
        format.html { head :unprocessable_entity }
        format.json { render json: { errors: @page_view.errors.full_messages }, status: :unprocessable_entity }
      end
    end
  end

  private

  def page_view_params
    params.require(:page_view).permit(:url, :user_agent)
  end
end
