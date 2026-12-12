# frozen_string_literal: true

module Editorial
  class ClubEventsController < BaseController
    before_action :set_event, only: %i[edit update destroy]

    def index
      @events = ClubEvent.order(starts_at: :desc).page(params[:page]).per(20)
    end

    def new
      @event = ClubEvent.new(starts_at: 1.week.from_now.change(hour: 19, min: 0))
    end

    def edit; end

    def create
      @event = ClubEvent.new(event_params.merge(author: current_user))

      if @event.save
        redirect_to editorial_club_events_path, notice: 'Événement ajouté à l’agenda.'
      else
        render :new, status: :unprocessable_content
      end
    end

    def update
      if @event.update(event_params)
        redirect_to editorial_club_events_path, notice: 'Événement mis à jour.'
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @event.destroy!
      redirect_to editorial_club_events_path, notice: 'Événement supprimé.'
    end

    private

    def set_event
      @event = ClubEvent.find(params.expect(:id))
    end

    def event_params
      params.expect(club_event: %i[title description category location starts_at ends_at])
    end
  end
end
