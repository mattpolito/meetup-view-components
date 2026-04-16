# frozen_string_literal: true

require "test_helper"

class BadgeComponentTest < ViewComponent::TestCase
  def test_renders_label
    render_inline(BadgeComponent.new(label: "Ruby", variant: :ruby))
    assert_selector "span", text: "Ruby"
  end
end
