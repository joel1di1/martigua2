# frozen_string_literal: true

module Editorial
  class ContactMessagesController < BaseController
    def index
      @subjects = ContactMessage.distinct.order(:subject).pluck(:subject)
      @selected_subject = params[:subject].presence
      @selected_status = params[:status].presence
      scope = filtered_messages.includes(:handled_by)

      respond_to do |format|
        format.html { @messages = scope.page(params[:page]).per(20) }
        format.csv do
          send_data ContactMessage.to_csv(scope),
                    filename: "messages-martigua-#{Time.zone.today}.csv",
                    type: 'text/csv; charset=utf-8'
        end
      end
    end

    def mark_handled
      message = ContactMessage.find(params.expect(:id))
      message.mark_handled!(current_user)
      redirect_to editorial_contact_messages_path, notice: 'Message marqué comme traité.'
    end

    def destroy
      message = ContactMessage.find(params.expect(:id))
      message.destroy!
      redirect_to editorial_contact_messages_path, notice: 'Message supprimé.'
    end

    private

    def filtered_messages
      scope = ContactMessage.recent
      scope = scope.where(subject: @selected_subject) if @selected_subject.present?
      scope = scope.unhandled if @selected_status == 'unhandled'
      scope = scope.handled if @selected_status == 'handled'
      scope
    end
  end
end
