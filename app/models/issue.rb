class Issue < ApplicationRecord
  belongs_to :project, touch: true
  belongs_to :author, class_name: "User"
  belongs_to :assignee, class_name: "User", optional: true

  enum :status, { backlog: 0, in_progress: 1, completed: 2 }, default: :backlog

  validates :title, presence: true
end
