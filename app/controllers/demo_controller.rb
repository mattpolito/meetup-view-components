# frozen_string_literal: true

class DemoController < ApplicationController
  def index
  end

  def view_components
    @next_meetup = Time.zone.local(2026, 4, 16, 18, 30, 0)
  end

  def phlex
    render Views::Demo::Showcase.new
  end
end
