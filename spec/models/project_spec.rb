require 'rails_helper'

RSpec.describe Project, type: :model do
  describe "validations" do
    it "is valid with a name and a user" do
      project = build(:project)
      expect(project).to be_valid
    end

    it "is invalid without a name" do
      project = build(:project, name: nil)
      expect(project).to_not be_valid
      expect(project.errors[:name]).to include(I18n.t('errors.messages.blank'))
    end

    it "is invalid without a user" do
      project = build(:project, user: nil)
      expect(project).to_not be_valid
      expect(project.errors[:user]).to include(I18n.t('errors.messages.required'))
    end
  end

  describe "associations" do
    it "has many tasks" do
      user = create(:user)
      project = create(:project, user: user)
      task1 = create(:task, project: project, user: user)
      task2 = create(:task, project: project, user: user)

      expect(project.tasks).to include(task1, task2)
    end

    it "destroys associated tasks when destroyed" do
      user = create(:user)
      project = create(:project, user: user)
      create(:task, project: project, user: user)

      expect { project.destroy }.to change { Task.count }.by(-1)
    end
  end
end
