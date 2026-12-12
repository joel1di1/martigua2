# frozen_string_literal: true

module Editorial
  class ClubAnnouncementsController < BaseController
    before_action :set_announcement, only: %i[edit update destroy]

    def index
      @announcements = ClubAnnouncement.recent.includes(:author).page(params[:page]).per(20)
    end

    def new
      @announcement = ClubAnnouncement.new
    end

    def edit; end

    def create
      @announcement = ClubAnnouncement.new(announcement_params.merge(author: current_user))

      if @announcement.save
        redirect_to editorial_club_announcements_path, notice: 'Annonce publiée aux membres.'
      else
        render :new, status: :unprocessable_content
      end
    end

    def update
      if @announcement.update(announcement_params)
        redirect_to editorial_club_announcements_path, notice: 'Annonce mise à jour.'
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @announcement.destroy!
      redirect_to editorial_club_announcements_path, notice: 'Annonce supprimée.'
    end

    private

    def set_announcement
      @announcement = ClubAnnouncement.find(params.expect(:id))
    end

    def announcement_params
      params.expect(club_announcement: %i[title body])
    end
  end
end
