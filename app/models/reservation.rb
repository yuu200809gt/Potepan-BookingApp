class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :people, presence: true
  validates :room_id, presence: true
  validate :start_end_check
  validate :min_human
  validate :start_today

  def start_end_check
    if Date.today >= end_date
      errors.add(:end_date, "はチェックイン日より後で登録してください")
    end
  end

  def min_human
    if people < 1
      errors.add(:people, "は1人以上で登録してください")
    end
  end

  def start_today
    if start_date < Date.today
      errors.add(:start_date, "は本日以降の日付で登録してください")
    end
  end
end
