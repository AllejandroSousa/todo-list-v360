class LabelsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_label, only: [:show, :update, :destroy]

  def show
    # Renders a page with all tasks for this label
    @tasks = @label.tasks.order(due_date: :asc, priority: :asc)
  end

  def create
    @label = current_user.labels.build(label_params)
    
    # Prefix with @ if the user forgot
    @label.name = "@#{@label.name}" unless @label.name.start_with?('@')
    
    if @label.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to filters_labels_path, notice: 'Label created.' }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("new_label_form", partial: "labels/form", locals: { label: @label }) }
        format.html { redirect_to filters_labels_path, alert: 'Error creating label.' }
      end
    end
  end

  def update
    # Ensure prefix @
    new_name = label_params[:name]
    new_name = "@#{new_name}" unless new_name.start_with?('@')
    
    if @label.update(label_params.merge(name: new_name))
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to filters_labels_path }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(@label, :form), partial: "labels/form", locals: { label: @label }) }
        format.html { redirect_to filters_labels_path, alert: 'Error updating label.' }
      end
    end
  end

  def destroy
    @label.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to filters_labels_path, notice: 'Label deleted.' }
    end
  end

  private

  def set_label
    @label = current_user.labels.find(params[:id])
  end

  def label_params
    params.require(:label).permit(:name, :color)
  end
end
