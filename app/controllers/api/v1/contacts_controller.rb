class Api::V1::ContactsController < ApplicationController
  before_action :set_contact, only: %i[ show update destroy ]
  before_action :authenticate

  # GET /contacts
  def index
    if @current_user.has_role? :admin
      @contacts = Contact.all
    else
      @company = Company.find(params[:company])
      @contacts = @company.contacts
    end

    @contacts = @contacts.limit(limit).offset(params[:offset])

    render json: @contacts, each_serializer: ContactSerializer
  end

  # GET /contacts/1
  def show
    if !@current_user.has_role? :admin
      @contact = @current_user.contacts.find(@contact.id)
    end

    render json: @contact, serializer: ContactSerializer
  end

  # POST /contacts
  def create
    @company = Company.find(params[:company_id])
    @contact = @company.contacts.build(contact_params)
    @contact.user_id = @current_user.id

    if @contact.save
      render json: @contact, status: :created, location: company_contact_url(@company, @contact), serializer: ContactSerializer
    else
      render json: @contact.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /contacts/1
  def update
    if !@current_user.has_role? :admin
      @contact = @current_user.contacts.find(@contact.id)
    end

    if @contact.update(contact_params)
      render json: @contact, serializer: ContactSerializer
    else
      render json: @contact.errors, status: :unprocessable_entity
    end
  end

  # DELETE /contacts/1
  def destroy
    if !@current_user.has_role? :admin
      @contact = @current_user.contacts.find(@contact.id)
    end

    if @contact.present?
      @contact.destroy!
    else
      render json: @contact.error, status: :unprocessable_entity
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_contact
      @contact = Contact.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def contact_params
      params.require(:contact).permit(:first_name, :last_name, :email, :phone, :role)
    end
end
