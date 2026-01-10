require 'rails_helper'

RSpec.describe "Api::V1::Reservations", type: :request do
  describe "POST /api/v1/reservations" do
    let(:payload1) do
      {
        start_date: "2021-03-12",
        end_date: "2021-03-16",
        nights: 4,
        guests: 4,
        adults: 2,
        children: 2,
        infants: 0,
        status: "accepted",
        guest: {
          id: 1,
          first_name: "Wayne",
          last_name: "Woodbridge",
          phone: "639123456789",
          email: "wayne_woodbridge@bnb.com"
        },
        currency: "AUD",
        payout_price: "3800.00",
        security_price: "500",
        total_price: "4500.00"
      }
    end

    let(:payload2) do
      {
        reservation: {
          start_date: "2021-03-12",
          end_date: "2021-03-16",
          expected_payout_amount: "3800.00",
          guest_details: {
            localized_description: "4 guests",
            number_of_adults: 2,
            number_of_children: 2,
            number_of_infants: 0
          },
          guest_email: "wayne_woodbridge@bnb.com",
          guest_first_name: "Wayne",
          guest_id: 1,
          guest_last_name: "Woodbridge",
          guest_phone_numbers: %w[639123456789 639123456789],
          listing_security_price_accurate: "500.00",
          host_currency: "AUD",
          nights: 4,
          number_of_guests: 4,
          status_type: "accepted",
          total_paid_amount_accurate: "4500.00"
        }
      }
    end

    let(:reservation) { { "id" => 1, "start_date" => "2026-01-01" } }
    let(:guest) { { "id" => 2, "first_name" => "John" } }

    shared_examples "successful reservation creation" do
      before do
        creator = instance_double("ReservationCreator", call: { success: true, reservation: reservation, guest: guest })
        allow(ReservationCreator).to receive(:new).with(kind_of(Hash)).and_return(creator)
        post "/api/v1/reservations", params: payload, as: :json
      end

      it "returns 201 status" do
        expect(response).to have_http_status(:created)
      end

      it "returns success with reservation and guest data" do
        body = JSON.parse(response.body)
        expect(body["success"]).to be true
        expect(body["reservation"]).to eq(reservation)
        expect(body["guest"]).to eq(guest)
      end
    end

    shared_examples "failed reservation creation" do
      let(:error_message) { "invalid payload" }

      before do
        creator = instance_double("ReservationCreator", call: { success: false, error: error_message })
        allow(ReservationCreator).to receive(:new).and_return(creator)
        post "/api/v1/reservations", params: payload, as: :json
      end

      it "returns 422 status" do
        expect(response).to have_http_status(:unprocessable_entity)
      end

      it "returns error message" do
        body = JSON.parse(response.body)
        expect(body["success"]).to be false
        expect(body["error"]).to eq(error_message)
      end
    end

    describe "Using Payload 1" do
      let(:payload) { payload1 }

      context "when ReservationCreator succeeds" do
        include_examples "successful reservation creation"
      end

      context "when ReservationCreator fails" do
        include_examples "failed reservation creation"
      end
    end

    describe "Using Payload 2" do
      let(:payload) { payload2 }

      context "when ReservationCreator succeeds" do
        include_examples "successful reservation creation"
      end

      context "when ReservationCreator fails" do
        include_examples "failed reservation creation"
      end
    end
  end
end
