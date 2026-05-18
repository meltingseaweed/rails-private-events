class EventattendingsController < ApplicationController
  def create
    # @event = Event.find(params[:event])
    @eventattending = current_user.attended_events.build(eventattending_params)

    if @eventattending.save!

      redirect_to root_path, notice: "Successfully joined the event :)"

    else
      render :new, status: :unprocessable_entity
    end
  end

  private
  def eventattending_params
    params.expect(eventattending: [ :event_attend, :attend_events ])
  end
end
