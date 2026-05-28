class FiltersLabelsController < ApplicationController
  before_action :authenticate_user!

  def index
    @labels = current_user.labels.order(:name)
    @filters = current_user.filters.order(:name)
    # the filters will be static in the view for now
  end
end
