class ReservationParserFactory
  def self.parser_for(payload)
    parsers = [
      ReservationParser::Payload1,
      ReservationParser::Payload2
      # Add future parsers here: ReservationParser::Payload3, etc.
    ]

    parsers.find { |parser| parser.matches?(payload) }
  end
end
