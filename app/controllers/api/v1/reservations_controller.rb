module Api
  module V1
    class ReservationsController < ApplicationController
      skip_before_action :verify_authenticity_token
      
      def create
        result = ReservationCreator.new(reservation_params.to_h).call
        
        if result[:success]
          render json: {
            success: true,
            reservation: result[:reservation],
            guest: result[:guest]
          }, status: :created
        else
          render json: {
            success: false,
            error: result[:error]
          }, status: :unprocessable_entity
        end
      end

      private

      def reservation_params
        params.permit!
      end
    end
  end
end