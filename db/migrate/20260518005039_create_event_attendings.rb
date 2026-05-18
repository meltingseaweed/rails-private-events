class CreateEventAttendings < ActiveRecord::Migration[8.1]
  def change
    create_table :event_attendings do |t|
      t.references :event_attend, null: false, foreign_key: true
      t.references :attend_event, null: false, foreign_key: true

      t.timestamps
    end
  end
end
