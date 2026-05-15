class OpenWeatherService
    def self.get_forecast(lat, lon)
        connection = Faraday.new("https://api.openweathermap.org") do |f|
            f.request :json
            f.response :json
        end
        response = connection.get("/data/2.5/weather", {
            lat: lat,
            lon: lon,
            appid: Rails.application.credentials.openweathermap_api_key,
            units: "imperial" # added to return temperatures in Fahrenheit, was receiving Kelvin before I realized
        })
        if response.body && response.body["main"]
            return {
                temperature: response.body["main"]["temp"],
                high: response.body["main"]["temp_max"],
                low: response.body["main"]["temp_min"]
            }
        end
        raise "Unable to fetch forecast from OpenWeather API - no response body or missing temperature information"
    end
end
