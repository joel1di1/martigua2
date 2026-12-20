# frozen_string_literal: true

module VisitorsHelper
  def resource_name
    :user
  end

  def resource
    @resource ||= User.new
  end

  # "11-12 janvier", or "31 jan. – 1er févr." across two months.
  def weekend_label(saturday)
    sunday = saturday + 1
    day = ->(date) { date.day == 1 ? '1er' : date.day.to_s }
    return "#{day.call(saturday)}-#{day.call(sunday)} #{l(sunday, format: '%B')}" if saturday.month == sunday.month

    "#{day.call(saturday)} #{l(saturday, format: '%b')} – #{day.call(sunday)} #{l(sunday, format: '%b')}"
  end
end
