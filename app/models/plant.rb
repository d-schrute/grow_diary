class Plant < ApplicationRecord
  validates :name, presence: true
  validates :planted_on, presence: true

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
end
