class MudaAction < ApplicationRecord
  belongs_to :user

  after_create :add_points_to_user

  private

  def add_points_to_user
    user.add_points(points || 1)
  end
end
