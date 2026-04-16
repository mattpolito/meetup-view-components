# frozen_string_literal: true

require "test_helper"

class CardComponentTest < ViewComponent::TestCase
  def test_renders_title_and_body
    render_inline(CardComponent.new(title: "Hi", body: "There"))
    assert_selector "h3", text: "Hi"
    assert_text "There"
  end
end
