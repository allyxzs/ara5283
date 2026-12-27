require "spec"
require "../src/ara5283"

describe Ara5283 do
  it "identifies itself in three languages" do
    Ara5283.summary("en").should contain("ARA 5283")
    Ara5283.summary("pt").should contain("ARA 5283")
    Ara5283.summary("es").should contain("ARA 5283")
  end

  it "has ideas in EN, PT and ES" do
    Ara5283::IDEAS.size.should eq(4)
    Ara5283::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5283.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5283::Task.new("a", true), Ara5283::Task.new("b")]
    Ara5283.tasks_done(tasks).should eq(1)
    guests = [Ara5283::Guest.new("Ana", 1, true), Ara5283::Guest.new("Bob", 2)]
    Ara5283.confirmed_count(guests).should eq(1)
    Ara5283.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5283.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5283::Moment.new("20:00", "toast"), Ara5283::Moment.new("19:00", "arrival")]
    Ara5283.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5283.search_ideas("", "en").size.should eq(4)
    Ara5283.privacy_note("en").should contain("device")
    Ara5283.privacy_note("pt").should contain("aparelho")
    Ara5283.privacy_note("es").should contain("dispositivo")
  end
end
