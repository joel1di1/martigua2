# frozen_string_literal: true

class ClubAnnouncementsController < ApplicationController
  offers_new_design

  def index
    @announcements = ClubAnnouncement.recent.includes(:author).page(params[:page]).per(20)
    mark_latest_seen
  end

  def dismiss
    mark_latest_seen
    redirect_to club_announcements_path
  end

  private

  def mark_latest_seen
    latest = ClubAnnouncement.recent.first
    return if latest.blank?
    return if current_user.last_announcement_seen_at.present? && current_user.last_announcement_seen_at >= latest.created_at

    current_user.update!(last_announcement_seen_at: latest.created_at)
  end
end
