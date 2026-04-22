class CreateClients < ActiveRecord::Migration[7.1]
  def change
    create_table :clients do |t|
      t.string :name
      t.string :phone
      t.text :message
      t.date :scheduled_date
      t.boolean :sent

      t.timestamps
    end
  end
end
