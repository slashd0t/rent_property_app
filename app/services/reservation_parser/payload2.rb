module ReservationParser
  class Payload2 < Base
    def self.matches?(payload)
      payload.key?('reservation') && !payload.key?('guest')
    end

    private

    def extract_guest_attributes
      guest_data = @payload['reservation']
      {
        email: guest_data['guest_email'],
        first_name: guest_data['guest_first_name'],
        last_name: guest_data['guest_last_name'],
        phone: guest_data.dig('guest_phone_numbers', 0),
        external_id: guest_data['guest_id']
      }
    end

    def extract_reservation_attributes
      reservation_data = @payload['reservation']
      guest_details = reservation_data['guest_details'] || {}
      {
        start_date: reservation_data['start_date'],
        end_date: reservation_data['end_date'],
        nights: reservation_data['nights'],
        guests: reservation_data['number_of_guests'],
        adults: guest_details['number_of_adults'],
        children: guest_details['number_of_children'],
        infants: guest_details['number_of_infants'],
        status: reservation_data['status_type'],
        currency: reservation_data['host_currency'],
        payout_price: reservation_data['expected_payout_amount'],
        security_price: reservation_data['listing_security_price_accurate'],
        total_price: reservation_data['total_paid_amount_accurate']
      }
    end
  end
end
