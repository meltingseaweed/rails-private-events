class EventsController < ApplicationController
  def index
  end
  def new
    @events = Event.new
  end

  def create
    @events = current_user.events.build(event_params)
    if @events.save!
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
