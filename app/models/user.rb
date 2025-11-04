class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :muda_actions, dependent: :destroy

  after_initialize :set_defaults, if: :new_record?

  def set_defaults
    self.total_points ||= 0
    self.level ||= 1
    self.title ||= "ムダのたまご"
  end

  def add_points(points)
    self.total_points += points
    update_level_and_title
    save
  end

  def update_level_and_title
    case total_points
    when 0..10
      self.level = 1
      self.title = "ムダのたまご"
    when 11..50
      self.level = 5
      self.title = "初級ムダリスト"
    when 51..150
      self.level = 10
      self.title = "ムダの探求者"
    when 151..300
      self.level = 20
      self.title = "無駄仙人"
    else
      self.level = 30
      self.title = "究極ムダ神"
    end
  end
end
