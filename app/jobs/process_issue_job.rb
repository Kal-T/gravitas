class ProcessIssueJob < ApplicationJob
  queue_as :default

  def perform(issue_id)
    issue = Issue.find_by(id: issue_id)
    return unless issue

    # Simulate some complex processing (e.g. sending a webhook, NLP categorization)
    Rails.logger.info "Starting background processing for Issue ##{issue.id}: #{issue.title}"
    sleep 2
    Rails.logger.info "Finished processing Issue ##{issue.id}"
  end
end
