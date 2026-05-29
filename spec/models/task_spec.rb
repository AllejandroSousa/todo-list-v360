require 'rails_helper'

RSpec.describe Task, type: :model do
  describe "validations" do
    it "is valid with content and a user" do
      task = build(:task)
      expect(task).to be_valid
    end

    it "is valid without a project (Inbox)" do
      task = build(:task, project: nil)
      expect(task).to be_valid
    end

    it "is invalid without content" do
      task = build(:task, content: nil)
      expect(task).to_not be_valid
      expect(task.errors[:content]).to include(I18n.t('errors.messages.blank'))
    end

    it "is invalid without a user" do
      task = build(:task, user: nil)
      expect(task).to_not be_valid
      expect(task.errors[:user]).to include(I18n.t('errors.messages.required'))
    end
  end

  describe "associations" do
    it "belongs to a project optionally" do
      project = create(:project)
      task = build(:task, project: project, user: project.user)
      expect(task.project).to eq(project)
    end
  end
end
