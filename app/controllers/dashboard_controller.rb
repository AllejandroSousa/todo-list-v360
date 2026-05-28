class DashboardController < ApplicationController
  before_action :authenticate_user!

  def inbox
    @tasks = current_user.tasks.where(project_id: nil, parent_id: nil, completed_at: nil).order(created_at: :desc)
  end

  def today
    @tasks = current_user.tasks.where(parent_id: nil, due_date: Date.current.beginning_of_day..Date.current.end_of_day, completed_at: nil).order(priority: :asc, created_at: :desc)
  end
end
