class IssuesController < ApplicationController
  before_action :set_project
  before_action :set_issue, only: %i[ edit update destroy ]

  def new
    @issue = @project.issues.build
  end

  def edit
  end

  def create
    @issue = @project.issues.build(issue_params)
    @issue.author = Current.user # Assign the logged in user as the creator

    respond_to do |format|
      if @issue.save
        ProcessIssueJob.perform_later(@issue.id)
        
        format.turbo_stream
        format.html { redirect_to @project, notice: "Issue was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @issue.update(issue_params)
        format.turbo_stream { render turbo_stream: turbo_stream.replace(@issue, partial: "issues/issue", locals: { issue: @issue }) }
        format.html { redirect_to @project, notice: "Issue was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @issue.destroy!

    redirect_to @project, notice: "Issue was successfully destroyed."
  end

  private
    def set_project
      @project = Project.find(params[:project_id])
    end

    def set_issue
      @issue = @project.issues.find(params[:id])
    end

    def issue_params
      params.require(:issue).permit(:title, :description, :status, :assignee_id)
    end
end
