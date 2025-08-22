class ApplicationController < ActionController::API
  before_action :authenticate
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  rescue_from JWT::VerificationError, with: :invalid_token
  rescue_from JWT::DecodeError, with: :decode_error

  LIMIT = 100

  def limit
    [ params.fetch(:limit, LIMIT).to_i, LIMIT ].min
  end

  private

  def authenticate
    authorization_header = request.headers["Authorization"]
    token = authorization_header.split(" ").last if authorization_header
    decoded_token = JsonWebToken.decode(token)

    @current_user = User.find(decoded_token[:user_id])
  end

  def invalid_token
    render json: { invalid_token: "invalid token" }
  end

  def decode_error
    render json: { decode_error: "decode error" }
  end

  def not_found
    render json: { error: "Not found" }, status: :not_found
  end

  def require_admin
    unless @current_user&.has_role? :admin
      render json: ActiveRecord::RecordNotFound
    end
  end
end
