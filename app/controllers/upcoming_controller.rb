class UpcomingController < ApplicationController
  before_action :authenticate_user!

  def index
    @start_date = params[:start_date].present? ? Date.parse(params[:start_date]) : Date.today
    @end_date = @start_date + 14.days
    
    # Pre-fill an array with the next 14 days so we can render empty days too
    @days = (@start_date..@end_date).to_a
    
    # Fetch tasks
    tasks = current_user.tasks.where(due_date: @start_date.beginning_of_day..@end_date.end_of_day).order(:due_date)
    
    # Group tasks by their due_date
    @tasks_by_date = tasks.group_by { |task| task.due_date.to_date }
  end
end
