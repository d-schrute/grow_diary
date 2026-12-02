class CreateStrains < ActiveRecord::Migration[8.1]
  def change
    create_table :strains do |t|
      t.string :name
      t.string :breeder
      t.string :genetics
      t.string :seed_type
      t.integer :sativa_percentage
      t.decimal :thc_percentage
      t.decimal :cbd_percentage
      t.string :taste
      t.string :effect
      t.string :aroma
      t.string :height_indoor
      t.string :yield_indoor
      t.string :height_outdoor
      t.string :yield_outdoor
      t.integer :flowering_days_min
      t.integer :flowering_days_max
      t.string :harvest_outdoor

      t.timestamps
    end
  end
end
