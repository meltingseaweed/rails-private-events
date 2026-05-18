class EventAttendingController < ApplicationController
  # First try defining create without New, can we do that?
  def create
    @event = Event.find(params[:id])
    if current_user.events << @event

    redirect_to root_path, notice: "Successfully joined the event :)"

    else
      render :new, status: :unprocessable_entity
    end
  end
end

# def create
#     @attending = EventAttending.new(attending_params)
#     if @attending.save
#       redirect_to root_path, notice: "Successfully joined the event!"
#     else
#       render :new, status: :unprocessable_entity
#     end
#   end

#   private
#   def attending_params
#     params.expect(eventattending: [ :event_attend_id, attend_event_id ])
#   end
