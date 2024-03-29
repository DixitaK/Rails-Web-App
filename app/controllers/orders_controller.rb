# frozen_string_literal: true

# app > controllers
class OrdersController < ApplicationController
  before_action :set_order, only: %i[ show edit update destroy ]
  before_action :set_order_permission, only: [:permission_policy, :permission]

  # GET /orders or /orders.json
  def index
    @q = Order.ransack(params[:q])
    ids = @q.result.to_a.pluck(:id)

    @orders = Order.where(id: ids).includes(:deliveries).paginate(page: params[:page], per_page:10)
  end

  # GET /orders/1 or /orders/1.json
  def show
  end

  # GET /orders/new
  def new
    @order = Order.new
    authorize_action_for @order
  end

  # GET /orders/1/edit
  def edit
  end

  # POST /orders or /orders.json
  def create
    @order = Order.new(order_params)
    authorize_action_for @order

    respond_to do |format|
      if @order.save
        current_user.add_role(:owner, @order)
        format.html { redirect_to order_url(@order), notice: "Order was successfully created." }
        format.json { render :show, status: :created, location: @order }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @order.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /orders/1 or /orders/1.json
  def update
    authorize_action_for @project

    respond_to do |format|
      if @order.update(order_params)
        format.html { redirect_to order_url(@order), notice: "Order was successfully updated." }
        format.json { render :show, status: :ok, location: @order }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @order.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /orders/1 or /orders/1.json
  def destroy
    authorize_action_for @project

    @order.destroy
    respond_to do |format|
      format.html { redirect_to orders_url, notice: "Order was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def permission_policy
    pp @order
    authorize_action_for @order
    @users = User.at_who session[:username]
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end
  
  def set_order_permission
    @order = Order.find(params[:order_id])
  end

  def order_params
    params.require(:order).permit(:order_type, :name)
  end
end
