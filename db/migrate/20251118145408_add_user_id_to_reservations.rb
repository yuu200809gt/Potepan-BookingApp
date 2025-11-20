class AddUserIdToReservations < ActiveRecord::Migration[7.2]
  def change
    add_reference :reservations, :user, null: true, foreign_key: true
  end
end
