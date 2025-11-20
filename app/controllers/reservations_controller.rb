class ReservationsController < ApplicationController
  def index
    @reservations = current_user.reservations.includes(:room)
  end

  def new
    @reservation = Reservation.new(room_id: @room.id)
  end

  def confirm
    @reservation = Reservation.new(reservation_params)
  end

  def create
    @reservation= current_user.reservations.build(reservation_params)

    if @reservation.save
      redirect_to reservations_path, notice: "予約が完了しました！"
    else
      render :confirm
    end
  end 

  def edit
    @reservation = Reservation.find(params[:id])
  end

  def update
    @reservation = Reservation.find(params[:id])
    if Reservation.update(reservation_params)
      @reservation.save
      redirect_to :reservations
    else
      render "edit", status: :unprocessable_entity
    end
  end

  def destroy
    @reservation = Reservation.find(params[:id])
    @reservation.destroy
    flash[:notice] = "予約を削除しました"
    redirect_to :reservation
  end

  private

  def reservation_params
    params.require(:reservation).permit(:room_id, :start_date, :end_date, :people)
  end

end
