class ForecastsController < ApplicationController
    def show
        @address = params[:address]
        begin
            # Use Geocoder gem to fetch more information about the address
            @geocode = Geocoder.search(@address).first
            # Create a cache key based on the country code and postal code
            @forecast_cache_key = "#{@geocode.country_code}/#{@geocode.postal_code}"
            # Check if the forecast is already cached for this location before instantiating forecast data
            @forecast_cache_exists = Rails.cache.exist?(@forecast_cache_key)
            # Fetch the forecast from OpenWeatherService, caching the result for 30 minutes to avoid hitting API limits
            @forecast = Rails.cache.fetch(@forecast_cache_key, expires_in: 30.minutes) do
                OpenWeatherService.get_forecast(@geocode.latitude, @geocode.longitude)
            end
        rescue => e
            logger.error "Error fetching forecast: #{e.message}"
            flash[:error] = e.message
        end
    end
end
