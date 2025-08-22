class Api::V1::CompaniesController < ApplicationController
  before_action :set_company, only: %i[ show update destroy ]
  before_action :authenticate

  # GET /companies
  def index
    if @current_user.has_role? :admin
      @companies = Company.all
    else
      @companies = @current_user.companies
    end

    @companies = @companies.limit(limit).offset(params[:offset])

    render json: @companies, each_serializer: CompanySerializer
  end

  # GET /companies/1
  def show
    if !@current_user.has_role? :admin
      @company = @current_user.companies.find(@company.id)
    end


    render json: @company, serializer: CompanySerializer
  end

  # POST /companies
  def create
    @company = Company.new(company_params)
    @company.user_id = @current_user.id
    if @company.save
      render json: @company, status: :created, location: @company, serializer: CompanySerializer
    else
      render json: @company.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /companies/1
  def update
    if !@current_user.has_role? :admin
      @company = @current_user.companies.find(@company.id)
    end

    if @company.update(company_params)
      render json: @company, serializer: CompanySerializer
    else
      render json: @company.errors, status: :unprocessable_entity
    end
  end

  # DELETE /companies/1
  def destroy
    if !@current_user.has_role? :admin
      @company = @current_user.companies.find(@company.id)
    end

    if @company.present?
      @company.destroy!
    else
      render json: @company.errors, status: :unprocessable_entity
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_company
      @company = Company.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def company_params
      params.require(:company).permit(:name, :industry, :website, :address)
    end
end
