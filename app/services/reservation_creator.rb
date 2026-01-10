class ReservationCreator
  def initialize(payload)
    @payload = payload
  end

  def call
    parser_class = ReservationParserFactory.parser_for(@payload)
    if parser_class.nil?
      return { success: false, error: 'Unsupported payload format' }
    end

    parsed_data = parser_class.new(@payload).parse

    ActiveRecord::Base.transaction do
      guest = find_or_create_guest(parsed_data[:guest_attributes])
      reservation = guest.reservations.create!(parsed_data[:reservation_attributes])

      { success: true, reservation: reservation, guest: guest }
    end
  rescue ActiveRecord::RecordInvalid => e
    { success: false, error: e.message }
  rescue StandardError => e
    { success: false, error: e.message }
  end

  private

  def find_or_create_guest(guest_attrs)
    guest = Guest.find_by(email: guest_attrs[:email])
    if guest
      guest.update(guest_attrs.except(:email))
      guest
    else
      Guest.create!(guest_attrs)
    end
  end
end
