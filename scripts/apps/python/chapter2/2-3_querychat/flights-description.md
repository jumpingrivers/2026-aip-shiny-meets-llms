The `nycflights13` package in R contains several related data frames that provide information about all flights departing from New York City (JFK, LGA, EWR) in 2013, along with supplementary data about airlines, airports, planes, and weather.

---

## 1. `flights` (Main Data Frame)

This data frame contains one row for each of the 336,776 flights that departed from NYC in 2013.

*   `year` (int): Year of flight departure (always 2013 for this dataset).
*   `month` (int): Month of flight departure (1-12).
*   `day` (int): Day of month of flight departure (1-31).
*   `dep_time` (int): Actual departure time (HHMM format, e.g., 517 for 05:17). Missing values indicate cancelled flights.
*   `sched_dep_time` (int): Scheduled departure time (HHMM format).
*   `dep_delay` (int): Departure delay in minutes. Negative values mean an early departure.
*   `arr_time` (int): Actual arrival time (HHMM format). Missing values indicate cancelled flights.
*   `sched_arr_time` (int): Scheduled arrival time (HHMM format).
*   `arr_delay` (int): Arrival delay in minutes. Negative values mean an early arrival.
*   `carrier` (chr): Two-letter carrier abbreviation (e.g., "UA" for United Airlines). Links to `airlines` table.
*   `flight` (int): Flight number.
*   `tailnum` (chr): Plane tail number (e.g., "N14228"). Links to `planes` table.
*   `origin` (chr): Origin airport FAA code (EWR, JFK, or LGA). Links to `airports` table.
*   `dest` (chr): Destination airport FAA code. Links to `airports` table.
*   `air_time` (int): Amount of time spent in the air, in minutes.
*   `distance` (int): Distance between origin and destination airports, in miles.
*   `hour` (int): Hour of scheduled departure (0-23).
*   `minute` (int): Minute of scheduled departure (0-59).
*   `time_hour` (dttm): Scheduled departure date and time as a POSIXct datetime object. Useful for joining with `weather` data.

---

## 2. `airlines`

This data frame provides a lookup between carrier codes and full names.

*   `carrier` (chr): Two-letter carrier abbreviation (e.g., "UA").
*   `name` (chr): Full name of the airline (e.g., "United Air Lines Inc.").

---

## 3. `airports`

This data frame contains information about 1,458 airports.

*   `faa` (chr): FAA airport code (e.g., "JFK").
*   `name` (chr): Full name of the airport (e.g., "John F Kennedy Intl").
*   `lat` (dbl): Latitude of the airport.
*   `lon` (dbl): Longitude of the airport.
*   `alt` (int): Altitude of the airport in feet.
*   `tz` (int): Timezone offset from UTC in hours.
*   `dst` (chr): Daylight Saving Time zone. (A = Standard, U = Unknown, E = Entry Daylight, M = Mid Daylight, P = Peak Daylight, S = Standard Time).
*   `tzone` (chr): Olson timezone (e.g., "America/New_York").

---

## 4. `planes`

This data frame contains details about 3,322 unique planes flown by the airlines.

*   `tailnum` (chr): Plane tail number (e.g., "N14228").
*   `year` (int): Year of manufacture of the plane.
*   `type` (chr): Type of aircraft.
*   `manufacturer` (chr): Manufacturer of the plane.
*   `model` (chr): Model of the plane.
*   `engines` (int): Number of engines on the plane.
*   `seats` (int): Number of seats on the plane.
*   `speed` (int): Maximum cruising speed of the plane (may be missing for many).
*   `engine` (chr): Type of engine (e.g., "Reciprocating," "Turbo-fan").

---

## 5. `weather`

Hourly weather observations for the three NYC airports (EWR, JFK, LGA) in 2013.

*   `origin` (chr): Airport FAA code (EWR, JFK, or LGA).
*   `year` (int): Year of observation (always 2013).
*   `month` (int): Month of observation.
*   `day` (int): Day of month of observation.
*   `hour` (int): Hour of observation (0-23).
*   `temp` (dbl): Temperature in Fahrenheit.
*   `dewp` (dbl): Dew point in Fahrenheit.
*   `humid` (dbl): Humidity in percent.
*   `wind_dir` (int): Wind direction in degrees.
*   `wind_speed` (dbl): Wind speed in mph.
*   `wind_gust` (dbl): Wind gust speed in mph.
*   `precip` (dbl): Precipitation in inches.
*   `pressure` (dbl): Sea level pressure in millibars.
*   `visib` (dbl): Visibility in miles.
*   `time_hour` (dttm): Date and time of observation as a POSIXct datetime object.
