class Plant < ApplicationRecord
  validates :name, presence: true
  validates :planted_on, presence: true
  validate :flowering_not_in_future



  def age_in_days
    (Date.current - planted_on).to_i
  end

  def flowering_days
    return nil if flowering_started_on.nil?

    (Date.current - flowering_started_on).to_i
  end

  def stage
    if harvested_on.present?
      "Geerntet"
    elsif flowering_started_on.present?
      "Blüte"
    else
      "Wachstum"
    end
  end

private

  def flowering_not_in_future
    return if flowering_started_on.nil?

    if flowering_started_on > Date.current
      errors.add(:flowering_started_on, "darf nicht in der Zukunft liegen")
    end
  end
end
