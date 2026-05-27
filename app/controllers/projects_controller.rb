class ProjectsController < ApplicationController
  before_action :set_project, only: [:show, :update, :destroy]

  def show
    @tasks = @project.tasks.order(created_at: :desc)
  end

  def create
    @project = current_user.projects.new(project_params)

    if @project.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back fallback_location: authenticated_root_path, notice: "Project was successfully created." }
      end
    else
      respond_to do |format|
        format.html { redirect_back fallback_location: authenticated_root_path, alert: "Error creating project." }
      end
    end
  end

  def update
    if @project.update(project_params)
      redirect_to authenticated_root_path, notice: "Project was successfully updated."
    else
      redirect_back fallback_location: authenticated_root_path, alert: "Error updating project."
    end
  end

  def destroy
    @project.destroy
    
    if request.referer&.include?(project_path(@project))
      redirect_to authenticated_root_path, notice: "Project was successfully deleted.", status: :see_other
    else
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to authenticated_root_path, notice: "Project was successfully deleted.", status: :see_other }
      end
    end
  end

  private

  def set_project
    @project = current_user.projects.find(params[:id])
  end

  def project_params
    params.require(:project).permit(:name, :color)
  end
end
