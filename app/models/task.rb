class Task < ApplicationRecord
  belongs_to :user
  belongs_to :project, optional: true
  has_many :task_labels, dependent: :destroy
  has_many :labels, through: :task_labels
  
  belongs_to :parent, class_name: "Task", optional: true
  has_many :subtasks, class_name: "Task", foreign_key: "parent_id", dependent: :destroy
  
  has_many :comments, dependent: :destroy
  has_many :task_activities, dependent: :destroy

  validates :content, presence: true

  after_create :log_creation
  after_update :log_updates

  private

  def log_creation
    task_activities.create!(
      user_id: user_id,
      action_name: "created",
      metadata: {}
    )
  end

  def log_updates
    if saved_change_to_completed_at?
      action = completed_at.present? ? "completed" : "uncompleted"
      task_activities.create!(user_id: user_id, action_name: action, metadata: {})
      
      # Complete children if parent is completed
      if completed_at.present?
        subtasks.where(completed_at: nil).find_each do |subtask|
          subtask.update(completed_at: completed_at)
        end
      end
    end

    if saved_change_to_priority?
      task_activities.create!(
        user_id: user_id,
        action_name: "changed_priority",
        metadata: { from: priority_before_last_save, to: priority }
      )
    end

    if saved_change_to_due_date?
      task_activities.create!(
        user_id: user_id,
        action_name: "changed_due_date",
        metadata: { from: due_date_before_last_save, to: due_date }
      )
    end
  end
end
