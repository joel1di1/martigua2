# frozen_string_literal: true

module Editorial
  class ShopOrdersController < BaseController
    def index
      @selected_status = params[:status].presence || 'paid'
      scope = filtered_orders.includes(:items)

      respond_to do |format|
        format.html { @orders = scope.page(params[:page]).per(25) }
        format.csv do
          send_data ShopOrder.to_csv(scope),
                    filename: "commandes-boutique-#{Time.zone.today}.csv",
                    type: 'text/csv; charset=utf-8'
        end
      end
    end

    def mark_delivered
      order = ShopOrder.find(params.expect(:id))
      order.mark_delivered!
      redirect_to editorial_shop_orders_path, notice: "Commande #{order.reference} marquée comme remise."
    end

    private

    def filtered_orders
      scope = ShopOrder.recent
      return scope if @selected_status == 'all'

      scope.where(status: @selected_status)
    end
  end
end
