class EventAttending < ApplicationRecord
  belongs_to :event_attend, class_name: "User"
  belongs_to :attend_event, class_name: "Event" # Looking at this line
end
