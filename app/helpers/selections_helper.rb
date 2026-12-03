# frozen_string_literal: true

module SelectionsHelper
  def selection_column_id(match, team)
    "selection-team-#{match.id}-#{team.id}"
  end
end
