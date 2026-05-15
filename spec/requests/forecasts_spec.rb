require 'rails_helper'

RSpec.describe "Forecasts", type: :request do
  describe "GET /" do
    it "returns http success" do
      get "/"
      expect(response).to have_http_status(:success)
    end

    it "should not return a forecast for an invalid address" do
      get "/", params: { address: "invalid_address" }
      expect(response).to have_http_status(:success)
      expect(assigns(:forecast)).to be_nil
      expect(flash[:error]).to be_present
    end

    it "should return a forecast for a valid address" do
      # Stub the Geocoder search to return a valid geocode for the test address
      allow(Geocoder).to receive(:search).with("Portland, OR").and_return([
        instance_double("Geocoder::Result::Google", latitude: 45.5152, longitude: -122.6784, country_code: "US", postal_code: "97201")
      ])
      # Stub the OpenWeatherService to return a valid forecast for the test coordinates
      allow(OpenWeatherService).to receive(:get_forecast).with(45.5152, -122.6784).and_return({
        temperature: 70.0,
        high: 75.0,
        low: 65.0
      })
      get "/", params: { address: "Portland, OR" }
      expect(response).to have_http_status(:success)
      expect(assigns(:forecast)).to be_present
      expect(assigns(:forecast)[:temperature]).to eq(70.0)
    end
  end
end
