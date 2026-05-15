class EventsController < ApplicationController
  def index
  end
  def new
    @event = Event.new
  end

  def create
    @event = current_user.events.build(event_params)
    if @event.save!
      redirect_to root_path, notice: "Even created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def event_params
      params.expect(event: [ :event_date ])
    end
end
