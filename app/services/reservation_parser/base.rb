module ReservationParser
  class Base
    def initialize(payload)
      @payload = payload
    end

    def parse
      {
        guest_attributes: extract_guest_attributes,
        reservation_attributes: extract_reservation_attributes
      }
    end

    # Override in subclasses
    def self.matches?(payload)
      raise NotImplementedError
    end

    private

    def extract_guest_attributes
      raise NotImplementedError
    end

    def extract_reservation_attributes
      raise NotImplementedError
    end
  end
end
