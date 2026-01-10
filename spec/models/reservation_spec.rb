require 'rails_helper'

RSpec.describe Reservation, type: :model do
  it 'is valid with valid attributes' do
    guest = Guest.new(email: 'test@example.com')
    reservation = Reservation.new(guest_id: 1, guest: guest, status: 'accepted', start_date: '2021-03-12', end_date: '2021-03-16')
    expect(reservation).to be_valid
  end

  it 'returns an error when end date is before start date' do
    guest = Guest.new(email: 'test@example.com')
    reservation = Reservation.new(guest_id: 1, guest: guest, status: 'accepted', start_date: '2021-03-16', end_date: '2021-03-12')
    expect(reservation).to_not be_valid
  end

  it 'belongs to a guest' do
    association = Reservation.reflect_on_association(:guest)
    expect(association.macro).to eq :belongs_to
  end
end
