# frozen_string_literal: true

class Components::TopicTag < Components::Base
  def initialize(text:, accent: :slate)
    @text = text
    @accent = accent.to_sym
  end

  def view_template
    span(class: token_classes) { @text }
  end

  private

  def token_classes
    base = [
      "font-medium",
      "inline-flex",
      "px-3",
      "py-1",
      "rounded-full",
      "text-xs"
    ]

    accent = case @accent
    when :ruby
      [
        "bg-red-50",
        "dark:bg-red-950/40",
        "dark:text-red-200",
        "text-red-800"
      ]
    when :emerald
      [
        "bg-emerald-50",
        "dark:bg-emerald-950/40",
        "dark:text-emerald-100",
        "text-emerald-900"
      ]
    else
      [
        "bg-slate-100",
        "dark:bg-slate-800",
        "dark:text-slate-200",
        "text-slate-800"
      ]
    end

    base + accent
  end
end
