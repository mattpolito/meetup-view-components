# frozen_string_literal: true

class Components::ScheduleItem < Components::Base
  def initialize(time_label:, title:, detail: nil)
    @time_label = time_label
    @title = title
    @detail = detail
  end

  def view_template
    div(class: "flex gap-3 border-l-2 border-rose-400 pl-4 dark:border-rose-500") do
      div(class: "w-24 shrink-0 text-sm font-medium text-rose-700 dark:text-rose-300") { @time_label }

      div do
        p(class: "font-medium text-slate-900 dark:text-slate-100") { @title }

        if @detail
          p(class: "text-sm text-slate-600 dark:text-slate-400") { @detail }
        end
      end
    end
  end
end
