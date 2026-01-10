module ReservationParser
  class Payload1 < Base
    def self.matches?(payload)
      payload.key?('guest')
    end

    private

    def extract_guest_attributes
      guest_data = @payload['guest']
      {
        email: guest_data['email'],
        first_name: guest_data['first_name'],
        last_name: guest_data['last_name'],
        phone: guest_data['phone'],
        external_id: guest_data['id']
      }
    end

    def extract_reservation_attributes
      {
        start_date: @payload['start_date'],
        end_date: @payload['end_date'],
        nights: @payload['nights'],
        guests: @payload['guests'],
        adults: @payload['adults'],
        children: @payload['children'],
        infants: @payload['infants'],
        status: @payload['status'],
        currency: @payload['currency'],
        payout_price: @payload['payout_price'],
        security_price: @payload['security_price'],
        total_price: @payload['total_price']
      }
    end
  end
end
