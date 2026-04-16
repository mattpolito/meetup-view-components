# frozen_string_literal: true

class Components::Metric < Components::Base
  def initialize(value:, label:)
    @value = value
    @label = label
  end

  def view_template
    div(class: "rounded-xl border border-slate-200 bg-gradient-to-b from-white to-slate-50 p-4 dark:border-slate-700 dark:from-slate-900 dark:to-slate-950") do
      p(class: "text-3xl font-semibold tabular-nums text-slate-900 dark:text-slate-50") { @value }
      p(class: "text-sm text-slate-500 dark:text-slate-400") { @label }
    end
  end
end
