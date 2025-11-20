class AddImageDataToReservations < ActiveRecord::Migration[7.2]
  def change
    add_column :reservations, :image_data, :text
  end
end
