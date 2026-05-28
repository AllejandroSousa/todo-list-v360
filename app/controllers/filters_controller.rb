class FiltersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_filter, only: [:show, :update, :destroy]

  def show
    @tasks = TaskQueryService.new(current_user, @filter.query).execute
  end

  def create
    @filter = current_user.filters.build(filter_params)
    
    respond_to do |format|
      if @filter.save
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("new_filter_form", partial: "filters/form", locals: { filter: @filter }) }
      end
    end
  end

  def update
    respond_to do |format|
      if @filter.update(filter_params)
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(@filter, :form), partial: "filters/form", locals: { filter: @filter }) }
      end
    end
  end

  def destroy
    @filter.destroy
    respond_to do |format|
      format.turbo_stream
    end
  end

  private

  def set_filter
    @filter = current_user.filters.find(params[:id])
  end

  def filter_params
    params.require(:filter).permit(:name, :color, :query, :is_favorite)
  end
end
