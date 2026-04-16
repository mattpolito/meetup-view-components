# frozen_string_literal: true

class MeetupEventComponent < ViewComponent::Base
  def initialize(name:, starts_at:, location:)
    @name = name
    @starts_at = starts_at
    @location = location
  end

  private

  def formatted_time
    @starts_at.strftime("%A, %b %-d · %-l:%M %p")
  end
end
