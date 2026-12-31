require "./spec_helper"

describe ApplianceCost do
  it "works out daily energy" do
    ApplianceCost.energy_kwh(2000, 1.5).should be_close(3, 1e-9)
    ApplianceCost.energy_kwh(1000, 10, 40, quantity: 2).should be_close(8, 1e-9)
  end

  it "summarises a year" do
    summary = ApplianceCost.summary(3, price: 0.25)
    summary.day.cost.should be_close(0.75, 1e-9)
    summary.week.kwh.should be_close(21, 1e-9)
    summary.month.kwh.should be_close(91.25, 1e-9)
    summary.year.kwh.should be_close(1095, 1e-9)
    summary.year.cost.should be_close(273.75, 1e-9)
    ApplianceCost.summary(1, 1, 3.5).year.kwh.should be_close(182.5, 1e-9)
  end

  it "works out the payback time" do
    ApplianceCost.payback_years(90, 30).should eq(3.0)
    ApplianceCost.payback_years(90, 0).should be_nil
  end

  it "refuses impossible values" do
    expect_raises(ArgumentError) { ApplianceCost.energy_kwh(-1, 1) }
    expect_raises(ArgumentError) { ApplianceCost.energy_kwh(100, 25) }
    expect_raises(ArgumentError) { ApplianceCost.energy_kwh(100, 1, 101) }
    expect_raises(ArgumentError) { ApplianceCost.energy_kwh(Float64::NAN, 1) }
    expect_raises(ArgumentError) { ApplianceCost.summary(1, 1, 8) }
  end
end
