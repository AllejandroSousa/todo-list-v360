require 'rails_helper'

RSpec.describe "Tasks", type: :request do
  let(:user) { create(:user) }

  before do
    sign_in user
  end

  describe "POST /tasks" do
    context "with valid parameters" do
      it "creates a new Task and returns turbo stream" do
        expect {
          post tasks_path, params: { task: { content: "New task" } }, as: :turbo_stream
        }.to change(Task, :count).by(1)

        expect(response).to have_http_status(:ok)
        expect(response.media_type).to eq Mime[:turbo_stream]
      end
    end

    context "with invalid parameters" do
      it "does not create a new Task" do
        expect {
          post tasks_path, params: { task: { content: "" } }, as: :turbo_stream
        }.to change(Task, :count).by(0)
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe "PATCH /tasks/:id" do
    let!(:task) { create(:task, user: user) }

    context "when completing a task" do
      it "updates completed_at and returns turbo stream" do
        patch task_path(task), params: { task: { completed_at: Time.current } }, as: :turbo_stream

        task.reload
        expect(task.completed_at).to be_present
        expect(response).to have_http_status(:ok)
        expect(response.media_type).to eq Mime[:turbo_stream]
      end
    end
  end
end
