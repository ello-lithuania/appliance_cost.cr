# appliance_cost

Electricity use and running cost of home appliances per day, week, month and year. A small Crystal shard without dependencies.

## Installation

Add this to your `shard.yml` and run `shards install`:

```yaml
dependencies:
  appliance_cost:
    github: ello-lithuania/appliance_cost.cr
```

## Usage

```crystal
require "appliance_cost"

daily = ApplianceCost.energy_kwh(2000, 1.5) # 2000 W for 1.5 h => 3.0 kWh
summary = ApplianceCost.summary(daily, price: 0.25)

summary.month.kwh # => 91.25
summary.year.cost # => 273.75

ApplianceCost.payback_years(90, 30) # => 3.0
```

There are no built-in electricity prices: use the price from your own bill. For a fridge or
a heater with a thermostat pass `duty_percent`, because the motor or the heating element
does not run all the time.

## Development

Run the tests with `crystal spec`.

## About

Made by [Buiciai](https://buiciai.lt/), a Lithuanian shop for the home. MIT licence.
