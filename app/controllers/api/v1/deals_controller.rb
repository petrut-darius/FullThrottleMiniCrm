class Api::V1::DealsController < ApplicationController
  before_action :set_deal, only: %i[ show update destroy ]
  before_action :authenticate

  # GET /deals
  def index
    if @current_user.has_role? :admin
      @deals = Deal.all
    else
      @contact = Contact.find(params[:contact])
      @deals = @contact.deals
    end

    @deals = @deals.where(status: params[:status]) if params[:status].present?
    @deals = @deals.limit(limit).offset(params[:offset])

    render json: @deals
  end

  # GET /deals/1
  def show
    if !@current_user.has_role? :admin
      @deal = @current_user.deals.find(@deal.id)
    end

    render json: @deal
  end

  # POST /deals
  def create
    @company = Company.find(params[:company_id])
    @contact = @company.contacts.find(params[:contact_id])
    @deal = @contact.deals.build(deal_params.merge(company: @company))
    @deal.user_id = @current_user.id

    if @deal.save
      render json: @deal, status: :created, location: company_contact_deal_url(@company, @contact, @deal)
    else
      render json: @deal.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /deals/1
  def update
    if !@current_user.has_role? :admin
      @deal = @current_user.deals.find(@deal.id)
    end

    if @deal.update(deal_params)
      render json: @deal
    else
      render json: @deal.errors, status: :unprocessable_entity
    end
  end

  # DELETE /deals/1
  def destroy
    if !@current_user.has_role? :admin
      @deal = @current_user.deals.find(@deal.id)
    end

    if @deal.present?
      @deal.destroy!
    else
      render json: @deal.errors, status: :unprocessable_entity
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_deal
      @deal = Deal.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def deal_params
      params.require(:deal).permit(:title, :amount, :status, :description)
    end
end
