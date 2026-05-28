class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_task, only: [:show, :update, :destroy, :edit, :activity, :duplicate]

  def new
    respond_to do |format|
      format.turbo_stream
    end
  end

  def show
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to authenticated_root_path }
    end
  end

  def activity
    @activities = @task.task_activities.order(created_at: :desc)
    respond_to do |format|
      format.turbo_stream
    end
  end

  def duplicate
    new_task = @task.dup
    new_task.completed_at = nil
    new_task.due_date = nil
    
    if new_task.save
      # Also duplicate labels
      @task.labels.each { |label| new_task.labels << label }
      
      @task = new_task
      respond_to do |format|
        format.turbo_stream { render :create }
      end
    else
      head :unprocessable_entity
    end
  end

  def edit
    respond_to do |format|
      format.turbo_stream
    end
  end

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
    params.require(:task).permit(:content, :description, :priority, :due_date, :project_id, :parent_id, :completed_at, label_ids: [])
  end
end
