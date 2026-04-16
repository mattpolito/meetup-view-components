# frozen_string_literal: true

class Views::Demo::Showcase < Views::Base
  def view_template
    div(class: "space-y-10") do
      demo_nav
      header_section
      phlex_examples_section
      footer_section
    end
  end

  private

  def demo_nav
    nav(class: "flex flex-wrap items-center gap-x-6 gap-y-2 border-b border-slate-200 pb-4 text-sm dark:border-slate-800", aria: { label: "Demo pages" }) do
      a(href: root_path, class: "font-medium text-slate-600 hover:text-slate-900 dark:text-slate-400 dark:hover:text-slate-100") { "Home" }
      a(href: view_components_demo_path, class: "font-medium text-slate-600 hover:text-slate-900 dark:text-slate-400 dark:hover:text-slate-100") { "ViewComponent demo" }
      span(class: "font-medium text-rose-700 dark:text-rose-300") { "Phlex demo" }
    end
  end

  def header_section
    div do
      p(class: "text-sm font-medium uppercase tracking-wide text-rose-700 dark:text-rose-300") { "Phlex · full-page view" }
      h1(class: "mt-2 text-3xl font-bold text-slate-900 dark:text-slate-50") { "Rendered entirely in Ruby" }
      p(class: "mt-3 max-w-2xl text-slate-600 dark:text-slate-300") do
        plain "This page is a "
        code(class: "rounded bg-slate-100 px-1.5 py-0.5 text-sm dark:bg-slate-800") { "Views::Demo::Showcase" }
        plain " Phlex view—no ERB. See the same meetup widgets built with ERB on the "
        a(href: view_components_demo_path, class: "font-medium text-rose-700 underline decoration-rose-400/40 underline-offset-2 hover:decoration-rose-600 dark:text-rose-300") { "ViewComponent demo" }
        plain " page."
      end
    end
  end

  def phlex_examples_section
    div(class: "space-y-8") do
      h2(class: "text-xl font-semibold text-slate-900 dark:text-slate-100") { "Phlex component examples" }

      div do
        h3(class: "mb-3 text-sm font-medium text-slate-500 dark:text-slate-400") { "TopicTag" }
        div(class: "flex flex-wrap gap-2") do
          render Components::TopicTag.new(text: "Ruby", accent: :ruby)
          render Components::TopicTag.new(text: "Rails 8", accent: :emerald)
          render Components::TopicTag.new(text: "Components", accent: :slate)
        end
      end

      div do
        h3(class: "mb-3 text-sm font-medium text-slate-500 dark:text-slate-400") { "Metric" }
        div(class: "grid gap-4 sm:grid-cols-3") do
          render Components::Metric.new(value: "42", label: "gems in the demo")
          render Components::Metric.new(value: "2", label: "frameworks shown")
          render Components::Metric.new(value: "∞", label: "pizza slices")
        end
      end

      div do
        h3(class: "mb-3 text-sm font-medium text-slate-500 dark:text-slate-400") { "ScheduleItem" }
        div(class: "space-y-4 rounded-xl border border-slate-200 bg-white p-5 dark:border-slate-700 dark:bg-slate-900") do
          render Components::ScheduleItem.new(time_label: "6:00", title: "Doors & networking", detail: "Grab a name tag and say hi.")
          render Components::ScheduleItem.new(time_label: "6:30", title: "ViewComponent vs Phlex", detail: "When to reach for each tool.")
          render Components::ScheduleItem.new(time_label: "7:30", title: "Q&A", detail: nil)
        end
      end
    end
  end

  def footer_section
    p(class: "text-sm text-slate-500 dark:text-slate-400") do
      plain "Built for RubyJax — "
      plain Time.zone.today.strftime("%B %Y")
    end
  end
end
