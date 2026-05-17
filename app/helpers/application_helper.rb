module ApplicationHelper
  def time_of_day_greeting
    hour = Time.current.hour
    case hour
    when 5..11  then "morning"
    when 12..17 then "afternoon"
    when 18..21 then "evening"
    else             "night"
    end
  end
end
