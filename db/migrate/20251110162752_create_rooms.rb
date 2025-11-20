class CreateRooms < ActiveRecord::Migration[7.2]
  def change
    create_table :rooms do |t|
      t.string :name
      t.string :detail
      t.decimal :price
      t.string :address

      t.timestamps
    end
  end
end
