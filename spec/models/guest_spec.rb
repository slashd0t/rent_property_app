require 'rails_helper'

RSpec.describe Guest, type: :model do
  describe 'create guest' do
  let(:valid_attrs) do
      {
        external_id: 'ext-123',
        first_name: 'Jane',
        last_name: 'Doe',
        email: 'jane@example.com'
      }
    end

    it 'is valid with valid attributes' do
      guest = Guest.new(valid_attrs)
      expect(guest).to be_valid
    end

    it 'validates presence of required attributes' do
      %i[email external_id first_name last_name].each do |attr|
        guest = Guest.new(valid_attrs.except(attr))
        expect(guest).not_to be_valid
        expect(guest.errors[attr]).to include("can't be blank")
      end
    end

    it 'validates email uniqueness' do
      Guest.create!(valid_attrs)
      guest = Guest.new(valid_attrs)
      expect(guest).not_to be_valid
      expect(guest.errors[:email]).to include("has already been taken")
    end

    it 'has many reservations' do
      guest = Guest.create!(valid_attrs)
      reservation = Reservation.create!(
        guest: guest,
        start_date: Date.today,
        end_date: Date.today + 1,
        status: 'confirmed'
      )

      expect(guest.reservations).to include(reservation)
    end
  end
end
