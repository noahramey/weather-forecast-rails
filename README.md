# Weather Forecast

Simple web application that allows users to enter an address and display a weather forecast for that address on the same web page.

In more detail, the Forecasts controller receives the address as a query parameter, searches for more detailed address information (latitude and longitude) via the Geocoder gem, makes a request to the Open Weather API to gather the current forecast data, and displays that to the user.

I opted to not make use of a database, as data did not need to be stored. Requests for forecasts are cached for 30 minutes, and do not need to be persisted to a database. (I believe I still generated the app without using the `--skip-database` flag, so SQLite configuration still exists but is not being used.)

For tests, I am using rspec and have created some basic controller and service test cases.