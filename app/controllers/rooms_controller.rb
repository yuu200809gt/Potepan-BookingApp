class RoomsController < ApplicationController
  before_action :set_room, only: [:show, :edit, :update, :destroy]

  def index
    @rooms = Room.all
    area = params[:area]
    keyword = params[:keyword]

    if params[:area].present?
      @rooms = @rooms.where("address LIKE ?", "%#{area}%")
    end

    if params[:keyword].present?
      @rooms = @rooms.where("name LIKE ? OR detail LIKE ?", "%#{keyword}%", "%#{keyword}%")
    end

    if params[:area].blank? && params[:keyword].blank?
      @rooms
    end
  end

  def new
    @room = Room.new
  end
  
  def create
    @room = current_user.rooms.build(room_params)

    if @room.save
      redirect_to rooms_path, notice: "施設登録しました"
    else
      render :new
    end
  end

  def show
    @reservation = @room.reservations.new
  end

  def edit;end

  def update
    @room = Room.find(params[:id])
    if @room.update(room_params)
      @room.save
      redirect_to :rooms
    else
      render "edit", status: :unprocessable_entity
    end
  end

  def destroy
    @room = Room.find(params[:id])
    @room.destroy
    flash[:notice] = "予定を削除しました"
    redirect_to rooms_path
  end

  private

  def set_room
    @room = Room.find(params[:id])
  end


  def room_params
    params.require(:room).permit(:name, :detail, :price, :address, :image)
  end

end
