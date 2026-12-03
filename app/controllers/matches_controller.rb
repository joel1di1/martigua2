# frozen_string_literal: true

class MatchesController < ApplicationController
  include PrefetchMatchData
  include SelectionBoard

  before_action :find_championship_for_match, only: %i[edit create update]
  before_action :find_match_by_id, only: %i[show edit update destroy selection invitations]

  def index
    @section = Section.find params.expect(:section_id)
    @next_matches = @section.next_matches(end_date: 1.year.from_now).includes(
      :local_team,
      :visitor_team,
      :day,
      :location,
      :championship,
      match_availabilities: :user
    )

    @current_user_is_player = current_user.player_of?(@section)
    preload_current_user_availabilities
    precompute_match_availability_counts
  end

  def show
    day = @match.day
    return if day.blank?

    @day_selections = Selection.joins(match: :day).where(matches: { day_id: day.id }).includes(:user, :team)
    @users_already_selected = @day_selections.map(&:user).uniq
    @team_by_user = {}
    @day_selections.each { |selection| @team_by_user[selection.user] = selection.team }
  end

  def new
    @section_team = Team.find_by(id: params[:section_team_id])
    @match = Match.new match_params
    @championship = @match.championship || Championship.new
    @wizard_step = new_match_wizard_step

    return unless params[:adversary_team_id].present? && @championship.persisted?

    @championship.enroll_team! Team.find_by(id: params[:adversary_team_id])
  end

  def edit; end

  def create
    @match = @championship.matches.new(match_params.except(:championship_id))
    if @match.save
      redirect_to section_championship_path(current_section, @championship), notice: 'Match créé'
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @match.update(match_params.except(:championship_id))
      redirect_to section_championship_path(current_section, @championship)
    else
      render :edit, status: :unprocessable_content
    end
  end

  def selection
    @user = current_section.users.find(params.expect(:user_id))
    team = @match.teams.find(params.expect(:team_id))

    # Selection#before_create drops the player's other selections of the day: their columns change too
    previous_match_ids = Selection.joins(:match).where(matches: { day_id: @match.day_id }, user: @user).pluck(:match_id)
    @selection = Selection.create! user: @user, team:, match: @match

    respond_to do |format|
      format.turbo_stream { render_selection_board_update(@match.day, previous_match_ids + [@match.id]) }
      format.html { redirect_with(fallback: section_match_path(current_section, @match)) }
      format.json { render json: {}, status: :created }
    end
  rescue ActiveRecord::RecordNotFound
    catch404
  end

  def destroy
    @match.destroy!
    redirect_with(fallback: root_path)
  end

  def invitations
    MatchInvitation.create!(match: @match, user: current_user)
    redirect_to section_path(current_section), notice: 'Relance envoyée !'
  end

  protected

  def match_params
    if params[:match].present?
      params.expect(match: %i[visitor_team_id local_team_id start_datetime end_datetime
                              meeting_datetime meeting_location location_id local_score visitor_score
                              day_id championship_id])
    else
      {}
    end
  end

  def find_championship_for_match
    championship_id = params[:championship_id] || params.expect(match: [:championship_id])[:championship_id]
    @championship = Championship.find(championship_id)
    verify_section_ownership!(:championships, id: @championship.id)
  rescue ActiveRecord::RecordNotFound
    catch404
  end

  def find_match_by_id
    @match = Match.find params.expect(:id)
    verify_section_ownership!(:championships, id: @match.championship_id)
  rescue ActiveRecord::RecordNotFound
    catch404
  end

  # Mirrors the cascading params check in views/matches/new so the step indicator
  # always reflects which question is actually being asked.
  def new_match_wizard_step
    match = params[:match] || {}
    return 1 if params[:section_team_id].blank?
    return 2 if match[:championship_id].blank?
    return 3 if match[:day_id].blank?
    return 4 if match[:location_id].blank?
    return 5 if params[:adversary_team_id].blank?

    6
  end
end
