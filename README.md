# rent-property-app

## Development Environment Setup

- NOTE: All commands should be ran in the root directory unless otherwise specified

### Installing Ruby
1. Install [rbenv](https://github.com/rbenv/rbenv)
2. Install a Ruby version using rbenv
   ```sh
   $ rbenv install 3.1.4
   ```
3. Set the Ruby version for this current root directory
   ```sh
   $ rbenv local 3.1.4
   ```
4. In the root directory we install the required Gems
   ```sh
   $ bundle install
   ```

### DB Migration
Setup the sqlite database
   ```
   $ rails db:migrate
   ```

### Running the test
Run the rspec test
   ```
   $ rspec
   ```

## Usage
1. Start the Rails server
  ```
  $ rails s -p 3000
  ```

## Testing the API endpoint using cUrl
Using Payload #1
```
curl --location 'http://localhost:3000/api/v1/reservations' \
--header 'Content-Type: application/json' \
--data-raw '{
   "start_date": "2021-03-12",
   "end_date": "2021-03-16",
   "nights": 4,
   "guests": 4,
   "adults": 2,
   "children": 2,
   "infants": 0,
   "status": "accepted",
   "guest": {
      "id": 1,
      "first_name": "Wayne",
      "last_name": "Woodbridge",
      "phone": "639123456789",
      "email": "wayne_woodbridge@bnb.com"
   },
   "currency": "AUD",
   "payout_price": "3800.00",
   "security_price": "500",
   "total_price": "4500.00"
}'
```

---

Using Payload #2
```
curl --location 'http://localhost:3000/api/v1/reservations' \
--header 'Content-Type: application/json' \
--data-raw '{
    "reservation": {
        "start_date": "2021-03-12",
        "end_date": "2021-03-16",
        "expected_payout_amount": "3800.00",
        "guest_details": {
          "localized_description": "4 guests",
          "number_of_adults": 2,
          "number_of_children": 2,
          "number_of_infants": 0
        },
        "guest_email": "wayne_woodbridge@bnb.com",
        "guest_first_name": "Wayne",
        "guest_id": 1,
        "guest_last_name": "Woodbridge",
        "guest_phone_numbers": [
            "639123456789",
            "639123456789"
        ],
        "listing_security_price_accurate": "500.00",
        "host_currency": "AUD",
        "nights": 4,
        "number_of_guests": 4,
        "status_type": "accepted",
        "total_paid_amount_accurate": "4500.00"
    }
}
'
```
