class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  has_many :authored_issues, class_name: "Issue", foreign_key: "author_id", dependent: :nullify
  has_many :assigned_issues, class_name: "Issue", foreign_key: "assignee_id", dependent: :nullify

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :name, presence: true
end
