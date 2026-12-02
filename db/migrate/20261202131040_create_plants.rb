class CreatePlants < ActiveRecord::Migration[8.1]
  def change
    create_table :plants do |t|
      t.string :name
      t.string :strain
      t.date :planted_on
      t.date :flowering_started_on
      t.date :harvested_on

      t.timestamps
    end
  end
end
