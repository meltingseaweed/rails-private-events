class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"
  has_many :event_attendings, foreign_key: "event_attend_id"
  has_many :attendees, through: :event_attendings, source: :event_attend
  # Unsure about "event_attending or event_attendings"
end
