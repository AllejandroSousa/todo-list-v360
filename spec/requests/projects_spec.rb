require 'rails_helper'

RSpec.describe "Projects", type: :request do
  let(:user) { User.create!(email: 'test@example.com', password: 'password') }
  let(:valid_attributes) { { name: 'New Project', color: '#ff0000' } }
  let(:invalid_attributes) { { name: '', color: '#ff0000' } }

  before do
    sign_in user
  end

  describe "GET /show" do
    it "returns http success" do
      project = user.projects.create!(valid_attributes)
      get project_path(project)
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new Project and returns turbo stream" do
        expect {
          post projects_path, params: { project: valid_attributes }, as: :turbo_stream
        }.to change(Project, :count).by(1)
        expect(response.media_type).to eq Mime[:turbo_stream]
      end

      it "redirects if format is html" do
        post projects_path, params: { project: valid_attributes }
        expect(response).to have_http_status(:redirect)
      end
    end

    context "with invalid parameters" do
      it "does not create a new Project" do
        expect {
          post projects_path, params: { project: invalid_attributes }
        }.to change(Project, :count).by(0)
      end
    end
  end

  describe "PATCH /update" do
    let(:project) { user.projects.create!(valid_attributes) }

    context "with valid parameters" do
      let(:new_attributes) { { name: 'Updated Name' } }

      it "updates the requested project" do
        patch project_path(project), params: { project: new_attributes }
        project.reload
        expect(project.name).to eq('Updated Name')
      end

      it "redirects to the root path" do
        patch project_path(project), params: { project: new_attributes }
        project.reload
        expect(response).to redirect_to(authenticated_root_path)
      end
    end
  end

  describe "DELETE /destroy" do
    let!(:project) { user.projects.create!(valid_attributes) }

    it "destroys the requested project" do
      expect {
        delete project_path(project)
      }.to change(Project, :count).by(-1)
    end

    it "redirects if referer is the project show page" do
      delete project_path(project), headers: { "HTTP_REFERER" => project_url(project) }
      expect(response).to redirect_to(authenticated_root_path)
    end

    it "returns turbo stream if referer is not the project show page" do
      delete project_path(project), headers: { "HTTP_REFERER" => inbox_url }, as: :turbo_stream
      expect(response.media_type).to eq Mime[:turbo_stream]
    end
  end
end
