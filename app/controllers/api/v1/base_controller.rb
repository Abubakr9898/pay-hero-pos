module Api
  module V1
    class BaseController < ActionController::API
      include DeviseTokenAuth::Concerns::SetUserByToken

      before_action :authenticate_user!

      rescue_from ActiveRecord::RecordNotFound do |e|
        render json: { errors: [{ message: e.message }] }, status: :not_found
      end

      rescue_from ActionController::ParameterMissing do |e|
        render json: { errors: [{ message: e.message }] }, status: :unprocessable_entity
      end
    end
  end
end
