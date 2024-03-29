# frozen_string_literal: true

# app > controllers
class DeliveriesController < ApplicationController
  before_action :set_order
  before_action :set_delivery only: [:show, :edit, :update, :destroy]

  # GET /deliveries
  # GET /deliveries.json
  def index
    @deliveries = Delivery.all
  end

  # GET /deliveries/1
  # GET /deliveries/1.json
  def show
  end

  # GET /deliveries/new
  def new
    @delivery = Delivery.new
  end

  # GET /deliveries/1/edit
  def edit
  end

  # delivery /deliveries
  # delivery /deliveries.json
  def create
    @delivery = Delivery.new(delivery_params)

    respond_to do |format|
      if @delivery.save

        # add owner
        current_user.add_role(:owner, @event)

        format.html { redirect_to order_delivery_path(@order, @delivery), notice: 'delivery was successfully created.' }
        format.json { render :show, status: :created, location: @delivery }
      else
        format.html { render :new }
        format.json { render json: @delivery.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /deliverys/1
  # PATCH/PUT /deliverys/1.json
  def update
    respond_to do |format|
      if @delivery.update(delivery_params)
        format.html { redirect_to order_delivery_url(@delivery), notice: 'delivery was successfully updated.' }
        format.json { render :show, status: :ok, location: @delivery }
      else
        format.html { render :edit }
        format.json { render json: @delivery.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /deliverys/1
  # DELETE /deliverys/1.json
  def destroy
    @delivery.destroy
    respond_to do |format|
      format.html { redirect_to deliverys_url, notice: 'delivery was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private

    def set_delivery
      @delivery = Delivery.find(params[:id])
    end

    def set_order
      @order = Order.find params[:order_id]
    end

    def delivery_params
      params.require(:delivery).permit(:date, :description, :order_id)
    end
end
