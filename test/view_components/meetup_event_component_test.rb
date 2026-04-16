# frozen_string_literal: true

require "test_helper"

class MeetupEventComponentTest < ViewComponent::TestCase
  def test_renders_event_details
    time = Time.zone.local(2026, 4, 24, 18, 30, 0)
    render_inline(MeetupEventComponent.new(name: "Meetup", starts_at: time, location: "Here"))
    assert_selector "p", text: "Meetup"
    assert_text "Here"
  end
end
