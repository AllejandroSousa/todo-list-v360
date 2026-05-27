class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_task, only: [:update, :destroy]

  def create
    @task = current_user.tasks.build(task_params)
    
    if @task.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back fallback_location: authenticated_root_path, notice: 'Task created.' }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.update('new_task_form', partial: 'tasks/form', locals: { task: @task }) }
        format.html { redirect_back fallback_location: authenticated_root_path, alert: 'Error creating task.' }
      end
    end
  end

  def update
    if @task.update(task_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back fallback_location: authenticated_root_path }
      end
    end
  end

  def destroy
    @task.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: authenticated_root_path, notice: 'Task deleted.' }
    end
  end

  private

  def set_task
    @task = current_user.tasks.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:content, :description, :due_date, :priority, :project_id, :completed_at, label_ids: [])
  end
end
