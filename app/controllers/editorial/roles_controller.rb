# frozen_string_literal: true

module Editorial
  class RolesController < BaseController
    before_action :require_super_admin!

    def index
      @roles = ClubAdminRole.where(name: ClubAdminRole::COMMUNICATION).includes(:user, :club).order('users.last_name, users.first_name')
      existing_user_ids = @roles.map(&:user_id)
      @available_users = User.joins(:participations)
                             .where(participations: { season: Season.current })
                             .where.not(id: existing_user_ids)
                             .where.not('email LIKE ?', "%@#{User::ANONYMIZED_EMAIL_DOMAIN}")
                             .distinct
                             .sort_by { |u| u.full_name_with_email.downcase }
    end

    def create
      user = User.find(params.expect(:user_id))
      club = EditorialAgenda.main_club || Club.first
      ClubAdminRole.find_or_create_by!(club:, user:, name: ClubAdminRole::COMMUNICATION)
      redirect_to editorial_roles_path, notice: "Droits communication accordés à #{user.full_name_with_email}."
    end

    def destroy
      role = ClubAdminRole.where(name: ClubAdminRole::COMMUNICATION).find(params.expect(:id))
      role.destroy!
      redirect_to editorial_roles_path, notice: 'Droits communication retirés.'
    end

    private

    def require_super_admin!
      return if current_user&.super_admin?

      redirect_to editorial_news_articles_path, alert: 'Réservé aux super-administrateurs.'
    end
  end
end
