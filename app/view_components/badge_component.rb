# frozen_string_literal: true

class BadgeComponent < ViewComponent::Base
  VARIANTS = {
    ruby: "bg-red-100 text-red-800 ring-red-600/20 dark:bg-red-950 dark:text-red-200",
    hotwire: "bg-amber-100 text-amber-900 ring-amber-600/20 dark:bg-amber-950 dark:text-amber-100",
    neutral: "bg-slate-100 text-slate-800 ring-slate-500/10 dark:bg-slate-800 dark:text-slate-200"
  }.freeze

  def initialize(label:, variant: :neutral)
    @label = label
    @variant = variant.to_sym
  end

  private

  def variant_classes
    VARIANTS.fetch(@variant, VARIANTS[:neutral])
  end
end
