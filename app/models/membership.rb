class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :workspace

  enum :role, { owner: 0, admin: 1, member: 2 }, default: :member, prefix: true

  validates :role, presence: true
  validates :user_id, uniqueness: { scope: :workspace_id }

  scope :owners, -> { where(role: :owner) }
  scope :admins, -> { where(role: :admin) }
  scope :members, -> { where(role: :member) }
  scope :with_user, -> { includes(:user) }

  def self.admin_or_owner
    admins.or(owners)
  end
end
