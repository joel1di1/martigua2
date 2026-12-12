# frozen_string_literal: true

class TrainingPresencesController < ApplicationController
  before_action :verify_coach!, only: %i[show confirm_presence]
  before_action :find_training
  before_action :find_player, only: %i[show confirm_presence]

  def show
    @presence = @training.training_presences.find_by(user: @player)
  end

  def create
    current_user.present_for! @training
    redirect_with(fallback: section_path(current_section))
  end

  def destroy
    current_user.not_present_for! @training
    redirect_with(fallback: section_path(current_section))
  end

  def confirm_presence
    if params[:present].present?
      @player.confirm_presence!(@training)
    else
      @player.confirm_no_presence!(@training)
    end

    respond_to do |format|
      format.turbo_stream do
        redirect_to section_training_user_training_presence_path(current_section, @training, @player)
      end
    end
  end

  private

  def find_training
    @training = Training.of_section(current_section).find(params.expect(:training_id))
  rescue ActiveRecord::RecordNotFound
    catch404
  end

  def find_player
    @player = current_section.users.find(params.expect(:user_id))
  rescue ActiveRecord::RecordNotFound
    catch404
  end
end
