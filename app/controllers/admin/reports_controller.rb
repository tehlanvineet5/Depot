class Admin::ReportsController < Admin::BaseController
  def index
    if params[:start_date].present? && params[:end_date].present?
      start_date = Date.parse(params[:start_date])
      end_date = Date.parse(params[:end_date])

      if end_date < start_date
        flash.now[:alert] = "End date cannot be earlier than start date."
        @start_date = 5.days.ago.to_date
        @end_date = Date.current
        set_orders_for_default_range
      else
        @start_date = start_date
        @end_date = end_date

        @orders = Order.where(
          created_at: start_date.beginning_of_day..end_date.end_of_day
        ).order(created_at: :desc)
      end
    else
      @start_date = 5.days.ago.to_date
      @end_date = Date.current

      set_orders_for_default_range
    end
  rescue Date::Error
    flash.now[:alert] = "Please select valid dates."
    @start_date = 5.days.ago.to_date
    @end_date = Date.current
    set_orders_for_default_range
  end

  private

    def set_orders_for_default_range
      @orders = Order.where(
        created_at: 5.days.ago..Time.current
      ).order(created_at: :desc)
    end
end
