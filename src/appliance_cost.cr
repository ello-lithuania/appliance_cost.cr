# Electricity use and running cost of home appliances.
#
# There are no built-in electricity prices: pass the price from your bill.
module ApplianceCost
  extend self

  VERSION = "1.0.0"

  # Energy and its cost over one period.
  record Period, kwh : Float64, cost : Float64

  # The same use over a day, week, month and year.
  record Summary, day : Period, week : Period, month : Period, year : Period

  # Kilowatt-hours used on a day when the appliance is on.
  #
  # *duty_percent* is the share of the time a thermostat really keeps the
  # appliance running.
  #
  # ```
  # ApplianceCost.energy_kwh(2000, 1.5)                 # => 3.0
  # ApplianceCost.energy_kwh(1000, 10, 40, quantity: 2) # => 8.0
  # ```
  def energy_kwh(watts : Number, hours : Number, duty_percent : Number = 100, quantity : Int = 1) : Float64
    raise ArgumentError.new("hours cannot exceed 24") if check(hours) > 24
    raise ArgumentError.new("duty cannot exceed 100 percent") if check(duty_percent) > 100
    check(watts) * hours * duty_percent / 100 * check(quantity) / 1000
  end

  # Spreads daily use over longer periods. A month is one twelfth of a
  # 365-day year.
  #
  # ```
  # ApplianceCost.summary(3, price: 0.25).year.cost # => 273.75
  # ```
  def summary(kwh_per_day : Number, price : Number, days_per_week : Number = 7) : Summary
    kwh = check(kwh_per_day)
    check(price)
    raise ArgumentError.new("a week has 7 days") if check(days_per_week) > 7
    year = kwh * days_per_week / 7 * 365
    Summary.new(
      day: period(kwh, price),
      week: period(kwh * days_per_week, price),
      month: period(year / 12, price),
      year: period(year, price),
    )
  end

  # Years until a dearer but more economical appliance pays for itself, or
  # `nil` when it saves nothing.
  #
  # ```
  # ApplianceCost.payback_years(90, 30) # => 3.0
  # ```
  def payback_years(extra_price : Number, yearly_saving : Number) : Float64?
    extra = check(extra_price)
    saving = yearly_saving.to_f64
    raise ArgumentError.new("saving must be a finite number") unless saving.finite?
    saving > 0 ? extra / saving : nil
  end

  private def period(kwh : Float64, price : Number) : Period
    Period.new(kwh, kwh * price)
  end

  private def check(value : Number) : Float64
    number = value.to_f64
    unless number.finite? && number >= 0
      raise ArgumentError.new("values must be zero or more")
    end
    number
  end
end
