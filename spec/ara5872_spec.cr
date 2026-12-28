require "spec"
require "../src/ara5872"

describe Ara5872 do
  it "identifies itself in three languages" do
    Ara5872.summary("en").should contain("ARA 5872")
    Ara5872.summary("pt").should contain("ARA 5872")
    Ara5872.summary("es").should contain("ARA 5872")
    Ara5872::FUNC["en"].empty?.should be_false
    Ara5872::FUNC["pt"].empty?.should be_false
    Ara5872::FUNC["es"].empty?.should be_false
  end

  it "has ideas in EN, PT and ES" do
    Ara5872::IDEAS.size.should eq(4)
    Ara5872::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and records" do
    Ara5872.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5872::Task.new("a", true), Ara5872::Task.new("b")]
    Ara5872.tasks_done(tasks).should eq(1)
    records = [Ara5872::Record.new("Orion", 1, true), Ara5872::Record.new("Crux", 2)]
    Ara5872.checked_count(records).should eq(1)
    Ara5872.records_in_group(records, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 28)
    Ara5872.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5872::Moment.new("23:00", "milky way"), Ara5872::Moment.new("21:00", "start")]
    Ara5872.sorted_moments(moments).first.note.should eq("start")
  end

  it "does night-sky math" do
    Ara5872.moon_illumination(0.0).should eq(0.0)
    Ara5872.moon_illumination(14.765).should be_close(100.0, 0.2)
    Ara5872.magnification(1200.0, 25.0).should eq(48.0)
    Ara5872.exit_pupil(200.0, 50.0).should eq(4.0)
    Ara5872.exposure_seconds(25.0).should eq(20.0)
    Ara5872.shadow_length(1.0, 45.0).should eq(1.0)
    Ara5872.expected_meteors(2.0, 60.0, 0.5).should eq(60.0)
    Ara5872.bortle_label(1, "en").empty?.should be_false
    Ara5872.bortle_label(9, "pt").empty?.should be_false
  end

  it "states safety and privacy in three languages" do
    Ara5872.safety_note("en").should contain("certified")
    Ara5872.safety_note("pt").should contain("certificado")
    Ara5872.safety_note("es").should contain("certificado")
    Ara5872.privacy_note("en").should contain("device")
    Ara5872.privacy_note("pt").should contain("aparelho")
    Ara5872.privacy_note("es").should contain("dispositivo")
    Ara5872.search_ideas("", "en").size.should eq(4)
  end
end
