# frozen_string_literal: true

# app > controllers
class AuditsController < ApplicationController
  def index
    if !params[:order_id].nil?
      return @audits = Order.find(params[:order_id])
                         .audits
                         .reorder(version: :desc)
                         .order(id: :desc)
                         .paginate(:page => params[:page])
    end

    if !params[:delivery_id].nil?
      return @audits = delivery.find(params[:delivery_id])
                         .audits
                         .reorder(version: :desc)
                         .order(id: :desc)
                         .paginate(:page => params[:page])
    end

    @audits = Audit
                .search("auditable_type", params[:auditable_type])
                .search("user_id", params[:user_id])
                .search(params[:f_field], params[:search])
                .order(id: :desc)
                .paginate(:page => params[:page])
  end


  private

  def audit_params
    params.require(:audits).permit(:order_type, :name, :date, :description, :service)
  end
end