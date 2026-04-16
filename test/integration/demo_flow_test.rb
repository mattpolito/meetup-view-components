# frozen_string_literal: true

require "test_helper"

class DemoFlowTest < ActionDispatch::IntegrationTest
  test "hub links to both demos" do
    get root_url(host: "localhost")
    assert_response :success
    assert_select "h1", text: /ViewComponent.*Phlex/
    assert_select "a[href=?]", view_components_demo_path
    assert_select "a[href=?]", phlex_demo_path
  end

  test "view component demo page" do
    get view_components_demo_url(host: "localhost")
    assert_response :success
    assert_includes response.body, "ERB-backed components"
    assert_includes response.body, "CardComponent"
    assert_not_includes response.body, "Components::TopicTag"
  end

  test "phlex demo page renders full Phlex view" do
    get phlex_demo_url(host: "localhost")
    assert_response :success
    assert_includes response.body, "Phlex · full-page view"
    assert_includes response.body, "TopicTag"
    assert_includes response.body, view_components_demo_path
  end
end
