require 'rails_helper'

describe OpenWeatherService do
  describe "get_forecast" do
    it "returns a hash with temperature, high, and low keys when given valid coordinates" do
      allow(Faraday).to receive(:new).and_return(
        instance_double("Faraday::Connection", get: instance_double("Faraday::Response", body: {
          "main" => {
            "temp" => 70.0,
            "temp_max" => 75.0,
            "temp_min" => 65.0
          }
        }))
      )
      # Use coordinates for Portland as an example
      lat = 45.5152
      lon = -122.6784
      forecast = OpenWeatherService.get_forecast(lat, lon)
      expect(forecast).to be_a(Hash)
      expect(forecast).to have_key(:temperature)
      expect(forecast).to have_key(:high)
      expect(forecast).to have_key(:low)
    end

    it "raises an error if the API response is missing expected data" do
      # Stub the Faraday connection to return an invalid response
      allow(Faraday).to receive(:new).and_return(
        instance_double("Faraday::Connection", get: instance_double("Faraday::Response", body: {}))
      )
      expect {
        OpenWeatherService.get_forecast(0, 0) # Coordinates won't matter since we're stubbing the response
      }.to raise_error(RuntimeError, /Unable to fetch forecast/)
    end
  end
end
