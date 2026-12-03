# frozen_string_literal: true

class SelectionsController < ApplicationController
  include SelectionBoard

  before_action :find_day, only: :index
  before_action :find_selection, only: :destroy

  def index
    load_selection_board(@day)
  end

  def destroy
    @selection.destroy!

    respond_to do |format|
      format.turbo_stream { render_selection_board_update(@selection.match.day, [@selection.match_id]) }
      format.html { redirect_with(fallback: root_path) }
    end
  end

  private

  def find_day
    @day = Day.find(params.expect(:day_id))
    verify_day_ownership!(@day)
  rescue ActiveRecord::RecordNotFound
    catch404
  end

  def find_selection
    @selection = Selection.find(params.expect(:id))
    verify_section_ownership!(:championships, id: @selection.match.championship_id)
  rescue ActiveRecord::RecordNotFound
    catch404
  end
end
