class AddImageDataToRooms < ActiveRecord::Migration[7.2]
  def change
    add_column :rooms, :image_data, :string
  end
end
