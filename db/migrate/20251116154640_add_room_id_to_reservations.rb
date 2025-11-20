class AddRoomIdToReservations < ActiveRecord::Migration[7.2]
  def change
    add_column :reservations, :room_id, :integer
  end
end
