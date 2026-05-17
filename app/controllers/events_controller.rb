class EventsController < ApplicationController
  def index
    @events = Event.all
  end
  def new
    @created_events = Event.new
  end

  def create
    @created_events = current_user.created_events.build(event_params)
    if @created_events.save!
      redirect_to root_path, notice: "Even created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @event = Event.find(params[:id])
  end

  private
    def event_params
      params.expect(event: [ :event_date ])
    end
end
